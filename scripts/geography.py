"""Scan both tracks, retaining exact L0 links and only explicit L1/L2 joins."""
import argparse
import csv
import io
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'observations' / 'geography.tsv'
RULES = {
    '归属': '境内|境內|南有|北有|西有|东有|左冯翊|高陵|渭水|博望|天上人间|黄河渡|地理关系|粮道|进军到|西凉到|州本身同名|江东地界|转阵营|转换阵营|渡口|驻地|渡河|国境|接管徐州|刘表.*三座|不在豫州|州治|首府|州府|同名|地盘|归属|一部分|屏障|兖州|汝南|小沛|首都|迁都|驻扎|郡治|必经|结合体|城池|城门|独有的郡|[一二三四五六七八九十0-9]郡',
    '方位': '地理|方位|接壤|相邻|毗邻|飞地|南北向|东西向|南北颠倒|东西颠倒|东西南北|东南西北|东边|西边|南边|北边|东面|西面|南面|北面|地界|四战之地|西北|西南|东北|东南|[东西南北]岸|向[东西南北]|[东西南北]侧|紧挨|上游|下游|沿途|四通八达',
    '舆图': '版图|疆域|地貌|地形|地势|地名|区划|地图(?!炮)|板块|漂移|中原|郡.{0,6}[县城]|城.{0,6}郡|中立城|芒砀山|搬山|挪移到了徐州|当阳|地盘|城门上',
    '距离': '方圆|半径|圆心|相距|距离|路程|[百千万0-9]余?里|近在咫尺|绕地球|隔江|贴在一块|紧挨着|忽近忽远|中立伏兵|东海帝王|时差|时间流速|东进|西进|南下|北上|地理位置',
    '空间': '传送|国道|瞬移|瞬间移动|异次元|空间|结界|领域|投影|连营之术|卫星|环绕|无敌区|固定地点|时区|东海龙|虾兵蟹将|刷新点|指定坟场|核心区域|时空',
}


def read(path):
    with (ROOT / path).open(encoding='utf-8') as f:
        yield from csv.reader(f, delimiter='\t')


def render(rules=RULES):
    scenes, theories = defaultdict(set), defaultdict(set)
    for ep, line, *_, oid, titles, url in list(read('observations/sources.tsv'))[1:]:
        scenes[ep, line].add(oid)
    for _, title, ep, stamp, text in list(read('theories/originals.tsv'))[1:]:
        theories[ep, stamp, text].add(title)
    patterns = [(k, re.compile(v)) for k, v in rules.items()]
    buf = io.StringIO()
    out = csv.writer(buf, delimiter='\t', lineterminator='\n')
    out.writerow('期号 行号 时间 轨道 线索 原文 所在观测 原话登记 视频'.split())
    for path in sorted((ROOT / 'data').glob('*/context.tsv')):
        for n, (ep, stamp, _, track, _, text, url) in enumerate(read(path), 1):
            if n == 1:
                continue
            hits = [k for k, pattern in patterns if pattern.search(text)]
            if hits:
                obs = scenes.get((ep, str(n)), ())
                names = theories.get((ep, stamp, text), ()) if track == '折棒' else ()
                out.writerow([ep, n, stamp, track, '|'.join(hits), text,
                              '|'.join(sorted(obs)), '|'.join(sorted(names)), url])
    return buf.getvalue()


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    content = render()
    if parser.parse_args().check:
        if OUT.read_text(encoding='utf-8') != content:
            raise SystemExit('请运行 python3 scripts/geography.py 更新线索')
    else:
        OUT.write_text(content, encoding='utf-8')
