"""Split blue and white subtitles at 5 Hz using a shared video decode."""
import argparse
import csv
import gzip
import shutil
import subprocess
import tempfile
import time
from pathlib import Path

from fetch import CACHE, DATA, INDEX, select_ids, verify

FPS = 5
TRACKS = ('blue', 'white')
SEGMENTS = CACHE / 'frames'


def images(source):
    while True:
        header = source.readline()
        if not header:
            break
        start, end, w, h = map(int, header.split())
        if not (0 <= start < end and 0 < w <= 900 and 0 < h <= 120):
            raise ValueError(f'invalid subtitle dimensions {header!r}')
        pixels = source.read(w * h)
        if len(pixels) != w * h:
            raise ValueError('truncated image')
        yield start, end, w, h, pixels


def split(video, row):
    verify(video, row)
    dest = SEGMENTS / video.stem
    with tempfile.TemporaryDirectory(dir=SEGMENTS) as work:
        work = Path(work)
        command = ['ffmpeg', '-nostdin', '-v', 'error', '-xerror', '-threads', '5',
                   '-i', video, '-vf', f'fps={FPS},scale=852:480,crop=852:112:0:368',
                   '-pix_fmt', 'yuv420p', '-f', 'rawvideo', '-']
        with subprocess.Popen(command, stdout=subprocess.PIPE) as ff:
            subprocess.run([CACHE/'tracks', work/'blue', work/'white'], stdin=ff.stdout, check=True)
        if ff.returncode:
            raise RuntimeError('video decode failed')
        temp = work/'ready'
        temp.mkdir()
        counts = []
        for track in TRACKS:
            with (work/track).open('rb') as src:
                count = sum(1 for _ in images(src))
                if not count:
                    raise ValueError(f'empty {track} track')
                counts.append(count)
                src.seek(0)
                with gzip.open(temp/(track+'.gz'), 'wb', compresslevel=1) as out:
                    shutil.copyfileobj(src, out)
        temp.rename(dest)
        return counts


def run(args):
    with INDEX.open(encoding='utf8') as f:
        rows = {r['id']:r for r in csv.DictReader(f, delimiter='\t')}
    SEGMENTS.mkdir(exist_ok=True)
    todo = dict.fromkeys(select_ids(args.episodes))
    failed = []
    last = time.monotonic()
    while todo:
        for key in list(todo):
            video = CACHE / f'{key}.mp4'
            if (SEGMENTS/key).is_dir() or (not args.rebuild and (DATA/key/'context.tsv').is_file()):
                del todo[key]
                continue
            if not video.exists():
                continue
            try:
                counts = split(video, rows[key])
                print(key, *counts, flush=True)
                if args.consume:
                    video.unlink()
            except Exception as exc:
                print(key, 'ERROR', exc, flush=True)
                failed.append(key)
            del todo[key]
            last = time.monotonic()
        if todo:
            if time.monotonic()-last > args.wait:
                break
            time.sleep(2)
    if failed or todo:
        raise SystemExit(f'Failed {failed}, unavailable {list(todo)}')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('episodes', nargs='+')
    p.add_argument('--rebuild', action='store_true')
    p.add_argument('--consume', action='store_true', help='remove temporary video after segmentation')
    p.add_argument('--wait', type=int, default=0, help='wait for incoming episodes (seconds idle)')
    run(p.parse_args())
