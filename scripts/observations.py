"""Build the scene index from curated ranges in the pinned two-track transcripts."""
import argparse
import csv
import re
import subprocess
from collections import defaultdict
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'observations'


def rows(path):
    with path.open(encoding='utf-8') as f:
        return list(csv.reader(f, delimiter='\t'))[1:]


@lru_cache(None)
def transcript(ep):
    return rows(ROOT / 'data' / ep / 'context.tsv')


def render():
    rev = subprocess.check_output(['git', 'rev-parse', 'HEAD:data'], cwd=ROOT, text=True).strip()
    base = f'https://github.com/new3-research/zhebang-subtitles/blob/{rev}'
    groups = {name: group for group, name, *_ in rows(ROOT / 'theories/originals.tsv')}
    models = (ROOT / 'theories/models.md').read_text().splitlines()
    links = defaultdict(list)
    events = {}
    for ref, titles, kind, note in rows(OUT / 'events.tsv'):
        ep, start, end = re.fullmatch(r'(\d{3}|re\d+):(\d+)-(\d+)', ref).groups()
        a, b = int(start), int(end)
        scene = transcript(ep)[a-2:b-1]
        if not (2 <= a <= b and len(scene) == b-a+1 and note and ref not in events):
            raise ValueError(ref)
        if kind not in ('台词', '画面', '转述') or (kind == '台词' and not any(r[3] == '原片' for r in scene)):
            raise ValueError((ref, kind))
        oid = f'obs-{ep}-{a}'
        source = f'[{ep} · {scene[0][1][:8]}]({scene[0][-1]}) · [双轨字幕 L{a}–{b}]({base}/data/{ep}/context.tsv?plain=1#L{a}-L{b})'
        names = titles.split('|')
        if len(set(names)) != len(names):
            raise ValueError(ref)
        for name in names:
            if name not in groups:
                raise ValueError(name)
            links[name].append(f'- [{oid}](scenes.md#{oid})　{note}')
        events[ref] = (ep, a, oid, source, kind, note, names)
    if len({v[2] for v in events.values()}) != len(events):
        raise ValueError('观测编号重复')
    index = ['# 剧情观测库', '', f'{len(events)} 条观测 · 关联 {len(links)}/{len(groups)} 条原理论 · [按期回查](scenes.md) · [数据表](events.tsv)', '',
             '先读剧情，再点「折棒原话」看解释。观测编号按期号与字幕起始行编排，同一事件可以关联多条理论。期号是解说期数，时间是视频位置。', '',
             '「台词」记录白字中的说法，人物可能误判。「画面」据折棒描述的镜头整理，未逐帧核验。「转述」依据蓝字回顾，可能跨期。观测均为整理者摘述，原文以双轨字幕和视频为准。', '',
             '维护时修改 events.tsv，行号包含表头。运行 python3 scripts/observations.py 和 python3 scripts/originals.py 刷新索引，追加 --check 可检查一致性。更新字幕子模块时须复核行号。', '']
    anchors = {}
    last = None
    for name, group in groups.items():
        if name not in links:
            continue
        if last != group:
            index.extend(['## '+group, ''])
            last = group
        row, = [l for l in models if l.startswith(f'| [{name}](')]
        slug = row.split('#', 1)[1].split(')', 1)[0]
        anchors[name] = f'[{name}](README.md#{slug})'
        decl = row.split(' | ')[1]
        index.extend(['### '+name, '', f'[折棒原话](../theories/README.md#{slug}) · {decl}', '', *links[name], ''])
    scenes = ['# 按期回查剧情观测', '', '[按理论查看](README.md)', '']
    for ep, a, oid, source, kind, note, names in sorted(events.values()):
        scenes.extend(['### '+oid, '', f'{source} · {kind}', '', note, '',
                       '关联理论　'+' · '.join(anchors[n] for n in names), ''])
    return {'README.md': '\n'.join(index), 'scenes.md': '\n'.join(scenes)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    for filename, content in render().items():
        path = OUT / filename
        if args.check:
            if path.read_text() != content:
                raise SystemExit(f'请刷新 {path}')
        else:
            path.write_text(content)
    print((OUT / 'README.md').read_text().splitlines()[2])
