"""从 B 站公开合集元数据重建索引，按需缓存无音频的 480p 视频供本地 OCR。"""
import argparse
import csv
import json
import math
import subprocess
import sys
import time
from pathlib import Path
from urllib.parse import urlencode, urlsplit


ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".cache"
DATA = ROOT / "data"
INDEX = DATA / "index.tsv"
FIELDS = ("id", "title", "bvid", "aid", "cid", "duration", "url")
IDS = [f"{n:03}" for n in range(1, 291)] + [f"re{n:02}" for n in range(1, 9)]
UA = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 Chrome/130.0.0.0 Safari/537.36"


def make_index(source):
    """输入为 /x/web-interface/view?bvid=BV1rjyYYjEjQ 的 JSON 响应。"""
    season = json.loads(source.read_text(encoding="utf-8"))["data"]["ugc_season"]
    if (season["id"], int(season["mid"])) != (4058111, 8878219):
        raise ValueError("作者或合集不匹配")
    episodes = [e for s in season["sections"] for e in s["episodes"]]
    if len(episodes) != len(IDS):
        raise ValueError("合集数量变化，请先核对正篇与重制版的编号")
    rows = []
    for key, ep in zip(IDS, episodes):
        number = "" if key == "001" else key if key.startswith("re") else f"{int(key):02}"
        if not ep["title"].startswith(f"三国杀up锐评新三国{number}："):
            raise ValueError(f"{key} 标题与序号不匹配")
        page, = ep["pages"]
        if ep["cid"] != page["cid"] or ep["arc"]["duration"] != page["duration"]:
            raise ValueError(f"{key} 分 P 数据不一致")
        rows.append(dict(id=key, title=ep["title"], bvid=ep["bvid"], aid=ep["aid"],
                         cid=ep["cid"], duration=page["duration"],
                         url=f"https://www.bilibili.com/video/{ep['bvid']}/"))
    for field in ("bvid", "aid", "cid"):
        if len({r[field] for r in rows}) != len(rows):
            raise ValueError(f"{field} 重复")
    with INDEX.open("w", encoding="utf-8", newline="") as output:
        writer = csv.DictWriter(output, fieldnames=FIELDS, delimiter="\t", lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def select_ids(specs):
    selected = {}
    for spec in specs:
        start, _, stop = spec.partition("-")
        i, j = IDS.index(start), IDS.index(stop or spec)
        if i > j:
            raise ValueError(f"范围无法倒序 {spec}")
        selected.update(dict.fromkeys(IDS[i:j+1]))
    return list(selected)


def verify(path, row):
    result = subprocess.run([
        "ffprobe", "-v", "error", "-of", "json", "-show_entries",
        "format=duration:stream=codec_name,width,height", str(path),
    ], capture_output=True, timeout=30)
    if result.returncode or result.stderr:
        raise ValueError("ffprobe 无法正常读取视频")
    info = json.loads(result.stdout)
    stream, = info["streams"]
    duration = float(info["format"]["duration"])
    if not math.isclose(duration, int(row["duration"]), abs_tol=2):
        raise ValueError(f"时长不匹配 {duration} 秒")
    if (stream["codec_name"] != "h264" or stream["height"] != 480
            or not 848 <= stream["width"] <= 856):
        raise ValueError(f"视频轨与预期不符 {stream}")


def request(url, referer, destination=None):
    args = ["curl", "-q", "-fsS", "--proto", "=https", "--connect-timeout", "12",
            "--max-time", "300" if destination else "30", "-A", UA, "-e", referer]
    if destination:
        args.extend(["-o", str(destination)])
    process = subprocess.run(args + [url], capture_output=True)
    if process.returncode:
        message = process.stderr.decode(errors="replace").strip().split("?")[0]
        raise ValueError(f"{urlsplit(url).hostname} curl {process.returncode} {message}")
    return process.stdout


def sources(payload):
    if payload["code"] != 0:
        raise ValueError(f"播放接口 {payload['code']} {payload.get('message', '')}")
    for track in payload["data"]["dash"]["video"]:
        if track["id"] != 32 or not track["codecs"].startswith("avc"):
            continue
        backups = track.get("backupUrl") or track.get("backup_url") or []
        urls = backups + [track.get("baseUrl") or track.get("base_url")]
        for url in dict.fromkeys(urls):
            parsed = urlsplit(url or "")
            if parsed.scheme == "https" and (parsed.hostname or "").endswith(".bilivideo.com"):
                yield url


def download(row, path):
    params = urlencode(dict(bvid=row["bvid"], cid=row["cid"], qn=16, fnval=16, fourk=0))
    payload = json.loads(request("https://api.bilibili.com/x/player/playurl?" + params, row["url"]))
    errors = []
    tmp = path.with_suffix(".part")
    for url in sources(payload):
        try:
            request(url, row["url"], tmp)
            verify(tmp, row)
            tmp.replace(path)
            return
        except (ValueError, KeyError, subprocess.TimeoutExpired) as error:
            errors.append(str(error))
        finally:
            tmp.unlink(missing_ok=True)
    raise ValueError(" / ".join(errors) or "没有公开的 480p AVC 视频轨")


def fetch(row, limit):
    key = row["id"]
    path = CACHE / f"{key}.mp4"
    subtitle = DATA / key / "context.tsv"
    while True:
        if subtitle.is_file() and subtitle.stat().st_size:
            return "字幕已存在"
        if path.is_file():
            try:
                verify(path, row)
                return "缓存已验证"
            except ValueError as error:
                print(f"{key} {error}，重新下载", flush=True)
                break
        if not limit or len(list(CACHE.glob("*.mp4"))) < limit:
            break
        time.sleep(3)
    for attempt in range(3):
        time.sleep((1, 5, 20)[attempt])
        try:
            download(row, path)
            return "下载已验证"
        except (ValueError, KeyError, TypeError, OSError, subprocess.TimeoutExpired) as error:
            if attempt == 2:
                raise
            print(f"{key} 第 {attempt + 1} 次失败 {error}", file=sys.stderr, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("episodes", nargs="*", help="例如 001 003-010 re01-re08")
    parser.add_argument("--max-cached", type=int, help="缓存上限，满时等待 OCR 释放空间")
    parser.add_argument("--index-from", type=Path, help="从本地 season.json 重建 data/index.tsv")
    args = parser.parse_args()
    if not args.episodes and not args.index_from:
        parser.error("请指定期号或 --index-from")
    if args.max_cached is not None and args.max_cached < 1:
        parser.error("--max-cached 必须是正整数")
    try:
        keys = select_ids(args.episodes)
    except ValueError as error:
        parser.error(f"无效的期号或范围 {error}")
    if args.index_from:
        make_index(args.index_from)
    if not keys:
        return 0
    CACHE.mkdir(exist_ok=True)
    with INDEX.open(encoding="utf-8", newline="") as f:
        rows = {r["id"]: r for r in csv.DictReader(f, delimiter="\t")}
    failed = []
    for key in keys:
        try:
            print(key, fetch(rows[key], args.max_cached), flush=True)
        except (ValueError, KeyError, TypeError, OSError, subprocess.TimeoutExpired) as error:
            failed.append(key)
            line = f"{key}\t{error}"
            print(line, file=sys.stderr, flush=True)
            with (CACHE / "fetch-errors.log").open("a", encoding="utf-8") as f:
                print(line, file=f)
    if failed:
        print("失败期号", *failed, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
