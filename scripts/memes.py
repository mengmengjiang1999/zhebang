"""Build a searchable quotation index independently of the Lean evidence."""
import argparse
import csv
import io
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DB = ROOT / 'memes'


def read(path):
    with path.open(encoding='utf-8', newline='') as f:
        return list(csv.reader(f, delimiter='\t'))[1:]


def seconds(t):
    m, s = t.split(':')
    return int(m) * 60 + float(s.replace(',', '.'))


def table(rows):
    buf = io.StringIO()
    csv.writer(buf, delimiter='\t', lineterminator='\n').writerows(rows)
    return buf.getvalue()


def build():
    episodes = {p.parent.name: read(p) for p in sorted((ROOT/'data').glob('*/context.tsv'))}
    index = [['梗名','关键词','期号','白字时间','原片白字','蓝字时间','折棒蓝字','梗点','原片定位','点评定位']]
    hits = [['梗名','期号','时间','白字命中','视频定位']]
    queue = [['期号','时间','折棒提示','附近白字（未核）','视频定位']]
    used = set()
    names = set()
    for name, tags, ep, at, white, blue, note in read(DB/'entries.tsv'):
        if name in names:
            raise ValueError(name)
        names.add(name)
        pair = []
        parts = white.split('|')
        for track, text in [('原片', part) for part in parts] + [('折棒', blue)]:
            matches = [r for r in episodes[ep] if r[3] == track and text in r[5]
                       and abs(seconds(r[1][3:])-seconds(at)) <= 45]
            if not matches or not text:
                raise ValueError((name, ep, at, text))
            row = min(matches, key=lambda r: abs(seconds(r[1][3:])-seconds(at)))
            pair.append(row)
            used.add((ep, row[1], track))
        *lines, b = pair
        lines.sort(key=lambda r: r[1])
        w = lines[0]
        index.append([name,tags,ep,' / '.join(r[1] for r in lines),' / '.join(r[5] for r in lines),b[1],b[5],note,w[6],b[6]])
        # Only flag other episodes. A repeated subtitle is not necessarily a new scene.
        for other, rows in episodes.items():
            if other == ep:
                continue
            for r in rows:
                if r[3] == '原片' and any(part in r[5] for part in parts):
                    hits.append([name,other,r[1],r[5],r[6]])
    for ep, rows in episodes.items():
        for i, r in enumerate(rows):
            if r[3] != '折棒' or (ep,r[1],r[3]) in used:
                continue
            if re.search('名台词|经典台词|名场面|表情包|流传度|出圈|金句|名梗', r[5]):
                near = dict.fromkeys(x[5] for x in rows[max(0,i-6):i+5] if x[3]=='原片')
                queue.append([ep,r[1],r[5],' / '.join(near) or '—',r[6]])
    return index, hits, queue


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('query', nargs='?')
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    index, hits, queue = build()
    if args.query:
        clean = lambda t: re.sub(r'[^\w]', '', t).lower()
        for row in index[1:] + hits[1:]:
            if any(clean(args.query) in clean(v) for v in row[:-1]):
                print(' ｜ '.join(row))
        return
    for filename, rows in [('index.tsv',index),('reuses.tsv',hits),('candidates.tsv',queue)]:
        path = DB / filename
        if args.check:
            if path.read_text(encoding='utf-8') != table(rows):
                raise SystemExit(f'{filename} 与源数据不一致')
        else:
            path.write_text(table(rows), encoding='utf-8')
        print(filename, len(rows)-1)


if __name__ == '__main__':
    main()
