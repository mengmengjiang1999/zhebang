"""Build a searchable quotation index independently of the Lean evidence."""
import argparse
import csv
import io
from itertools import product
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


def clean(text):
    return re.sub(r'[^\w]', '', text).lower()


def locate(rows, at, white, blue):
    """Resolve the closest complete ordered take, including replayed captions."""
    parts = [] if white == '—' else white.split('|')
    window = [(i, r, abs(seconds(r[1][3:]) - seconds(at))) for i, r in enumerate(rows)]
    def choices(track, text):
        hits = [(i, r, d) for i, r, d in window if d <= 45 and r[3] == track and text in r[5]]
        if not text or not hits:
            raise ValueError((rows[0][0], at, track, text))
        return hits
    runs = product(*(choices('原片', part) for part in parts))
    ordered = (run for run in runs if all(a[0] < b[0] for a, b in zip(run, run[1:])))
    take = min(ordered, key=lambda run: sum(x[2] for x in run), default=None)
    if take is None:
        raise ValueError((rows[0][0], at, '白字顺序不匹配', white))
    return [x[1] for x in take], min(choices('折棒', blue), key=lambda x: x[2])[1]


def commentary(rows, anchor, note):
    """Check attributed quotations against consecutive commentary cues."""
    marker = '折棒：“'
    if marker not in note:
        return anchor[5]
    quote = note.split(marker, 1)[1]
    target = re.sub(r'[^\w]', '', quote)
    if not quote.endswith('”') or not target:
        raise ValueError(f'折棒引语格式错误：{note}')
    parts = []
    for i in range(rows.index(anchor), len(rows)):
        if rows[i][3] != '折棒':
            continue
        parts.append(rows[i][5])
        found = re.sub(r'[^\w]', '', ''.join(parts))
        if found == target:
            return ' / '.join(parts)
        if not target.startswith(found):
            break
    raise ValueError(f'{anchor[0]} {anchor[1]} 折棒引语与连续蓝字不符：{quote}')


def catalogue(index):
    out = ['# 新三国梗库 · 分期目录', '',
           f'共 {len(index)-1} 条。点击时间回看台词或折棒点评。仅有解说出处的条目在原片栏标为“—”。',
           '', '[查看两轨原文](index.tsv) · [复用线索](reuses.tsv) · [收录规则](README.md)']
    section = None
    for name, _, ep, t, _, bt, _, note, link, blink in sorted(
            index[1:], key=lambda r: (r[2], r[5] if r[3] == '—' else r[3])):
        first = 1 if ep.startswith('re') else (int(ep)-1)//50*50+1
        group = '重制版' if ep.startswith('re') else f'{first:03d}–{min(first+49,290):03d} 期'
        if group != section:
            out.extend(['', '## '+group, '', '| 期号 | 梗名 | 原片 | 折棒 | 梗点 |','|---|---|---|---|---|'])
            section = group
        scene = '—' if t == '—' else f'[{t[3:8]}]({link})'
        out.append(f'| {ep} | {name} | {scene} | [{bt[3:8]}]({blink}) | {note} |')
    return '\n'.join(out)+'\n'


def build():
    episodes = {p.parent.name: read(p) for p in sorted((ROOT/'data').glob('*/context.tsv'))}
    index = [['梗名','关键词','期号','白字时间','原片白字','蓝字时间','折棒蓝字','梗点','原片定位','点评定位']]
    hits = [['梗名','期号','时间','来源','命中原文','视频定位']]
    queue = [['期号','时间','折棒提示','附近白字（未核）','视频定位']]
    reviewed = {(e, t, text): decision for e, t, text, decision in read(DB/'reviewed.tsv')}
    used = set()
    names = set()
    for name, tags, ep, at, white, blue, note in read(DB/'entries.tsv'):
        if name in names:
            raise ValueError(name)
        names.add(name)
        lines, b = locate(episodes[ep], at, white, blue)
        used.add((ep, b[1], b[3]))
        w = lines[0] if lines else None
        index.append([name,tags,ep,' / '.join(r[1] for r in lines) or '—',' / '.join(r[5] for r in lines) or '—',b[1],commentary(episodes[ep], b, note),note,w[6] if w else '—',b[6]])
    # Short or generic lines are candidates only. Keep the track and link for review.
    phrases = {}
    for name, _, _, _, white, _, _ in read(DB/'entries.tsv'):
        variants = [clean(name)] + [clean(x) for x in white.split('|')]
        for phrase in set(v for v in variants if len(v) >= 4):
            phrases.setdefault(phrase, set()).add(name)
    for name, aliases in read(DB/'aliases.tsv'):
        if name not in names:
            raise ValueError(name)
        for alias in aliases.split('|'):
            if len(clean(alias)) < 3:
                raise ValueError(alias)
            phrases.setdefault(clean(alias), set()).add(name)
    pattern = re.compile('|'.join(sorted(phrases, key=lambda v: (-len(v), v))))
    home = {r[0]: r[2] for r in index[1:]}
    for decision in reviewed.values():
        if not decision.startswith('!') and decision not in names:
            raise ValueError(decision)
    for ep, rows in episodes.items():
        for i, r in enumerate(rows):
            matched = set()
            for match in pattern.finditer(clean(r[5])):
                matched.update(phrases[match.group()])
            for name in sorted(matched):
                if home[name] != ep:
                    hits.append([name,ep,r[1],r[3],r[5],r[6]])
            if r[3] != '折棒':
                continue
            if reviewed.pop((ep,r[1],r[5]), None) or (ep,r[1],r[3]) in used:
                continue
            if re.search('名台词|经典台词|名场面|表情包|流传度|出圈|金句|名梗|名言|经典病句|经典的台词|经典名句|逆天台词|什么话呀这是|我是幻听了吗|这是人话吗', r[5]):
                near = dict.fromkeys(x[5] for x in rows[max(0,i-6):i+5] if x[3]=='原片')
                queue.append([ep,r[1],r[5],' / '.join(near) or '—',r[6]])
    if reviewed:
        raise ValueError(f'复核记录与蓝字不符：{list(reviewed)[:3]}')
    hits[1:] = sorted(hits[1:], key=lambda row: row[0])
    return index, hits, queue


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('query', nargs='?')
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    index, hits, queue = build()
    if args.query:
        needle = clean(args.query)
        if not needle:
            parser.error('请输入检索词')
        related = {r[0] for r in hits[1:] if needle in clean(r[4])}
        related.update(n for n, aliases in read(DB/'aliases.tsv')
                       if any(needle in clean(v) for v in aliases.split('|')))
        related.update(r[0] for r in index[1:] if any(needle in clean(v) for v in r[:8]))
        for row in index[1:] + hits[1:]:
            if row[0] in related or needle == clean(row[1]):
                print(' ｜ '.join(row))
        return
    for filename, rows in [('index.tsv',index),('reuses.tsv',hits),('candidates.tsv',queue),
                           ('catalogue.md',index)]:
        content = catalogue(rows) if filename.endswith('.md') else table(rows)
        path = DB / filename
        if args.check:
            if path.read_text(encoding='utf-8') != content:
                raise SystemExit(f'{filename} 与源数据不一致')
        else:
            path.write_text(content, encoding='utf-8')
        print(filename, len(rows)-1)


if __name__ == '__main__':
    main()
