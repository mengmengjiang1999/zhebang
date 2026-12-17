"""Verify original blue subtitles and render the standalone theory catalogue."""
import argparse
import csv
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / 'theories'


@lru_cache(None)
def episode(ep):
    with (ROOT / 'data' / ep / 'context.tsv').open(encoding='utf-8') as f:
        return {(r['开始'], r['字幕']): r['视频定位']
                for r in csv.DictReader(f, delimiter='\t') if r['来源'] == '折棒'}


def render():
    groups = {}
    seen = set()
    with (LIB / 'originals.tsv').open(encoding='utf-8') as f:
        rows = csv.reader(f, delimiter='\t')
        next(rows)
        for group, title, ep, time, quote in rows:
            url = episode(ep).get((time, quote))
            key = (title, ep, time, quote)
            if not url or not group or not title or key in seen:
                raise ValueError(key)
            seen.add(key)
            items = groups.setdefault(group, {}).setdefault(title, [])
            label = f'{ep} · {time[3:8]}'
            items.append(f'[{label}]({url})　{quote}')
    total = sum(map(len, groups.values()))
    out = ['# 折棒原理论库', '',
           f'{len(groups)} 个主题 · {total} 条说法 · {len(seen)} 条蓝字摘录　｜　[检索表](originals.tsv)', '',
           '粗体标题用于检索，由整理者拟定。每行正文摘自折棒蓝字，点击期号和时间回看视频。不同期或不连续的字幕分行列出，猜想、反问和后来的修订保留原有措辞。识别稿可能有错字。', '',
           ' · '.join(f'[{g}](#{g})' for g in groups)]
    observed = {line[4:] for line in (ROOT / 'observations/README.md').read_text().splitlines()
                if line.startswith('### ')}
    for group, entries in groups.items():
        out.extend(['', '## '+group])
        for title, lines in entries.items():
            out.extend(['', '### '+title, ''])
            if title in observed:
                slug = ''.join(c for c in title.lower() if c.isalnum())
                out.extend([f'[关联剧情观测](../observations/README.md#{slug})', ''])
            out.extend('- '+line for line in lines)
    return '\n'.join(out)+'\n'


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    target = LIB / 'README.md'
    result = render()
    if args.check:
        if target.read_text(encoding='utf-8') != result:
            raise SystemExit('请运行 python3 scripts/originals.py 更新原理论库')
    else:
        target.write_text(result, encoding='utf-8')
    print(result.splitlines()[2])
