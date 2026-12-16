"""Build the crosswalk. Lean checks actual dependencies in CheckModels.lean."""
import argparse
import csv
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / 'theories'


def rows(name):
    with (LIB / (name + '.tsv')).open(encoding='utf-8') as f:
        reader = csv.reader(f, delimiter='\t')
        next(reader)
        yield from reader


def link(name, file, line):
    return f'[`{name}`](../Zhebang/{file}#L{line})'


def render():
    sources = {(ep, t, q): set(mods.split(','))
               for _, mods, ep, t, track, q, _ in rows('sources') if track == '折棒'}
    originals = {}
    groups = {}
    for group, title, ep, t, q in rows('originals'):
        groups[title] = group
        originals.setdefault(title, []).append((ep, t, q))
    proofs = {key: (file, int(line)) for key, file, line in rows('proofs')}
    imports = (ROOT/'Zhebang.lean').read_text().splitlines()
    headings = {line[4:]: re.sub(r'[^\w-]', '', line[4:]).lower()
                for line in (LIB/'README.md').read_text(encoding='utf-8').splitlines()
                if line.startswith('### ')}
    models = {}
    for title, decl, proof, scope in rows('models'):
        if title not in originals or title in models or not scope.strip():
            raise ValueError(title)
        module, name = decl.split('.')
        modules = {module, proof.split('.')[0]}
        for mod in modules:
            if f'import Zhebang.{mod}' not in imports:
                raise ValueError(mod)
        for cue in originals[title]:
            if not modules.intersection(sources.get(cue, set())):
                raise ValueError((title, '对应模块缺少蓝字引用', cue))
        text = (ROOT/'Zhebang'/f'{module}.lean').read_text().splitlines()
        matches = [i for i, line in enumerate(text, 1)
                   if re.match(r'(def|structure|inductive|abbrev) '+re.escape(name)+r'\b', line)]
        if len(matches) != 1:
            raise ValueError(decl)
        file, line = proofs[proof]
        src = (ROOT/'Zhebang'/file).read_text().splitlines()[line-1]
        if not re.match(r'theorem '+re.escape(proof.split('.')[-1])+r'\b', src):
            raise ValueError(proof)
        models[title] = (link(decl, module+'.lean', matches[0]), link(proof, file, line), scope)
    missing = originals.keys() - models.keys()
    if missing:
        raise ValueError(f'未登记 {len(missing)} 条：{sorted(missing)}')
    out = ['# 原理论与 Lean 模型对照', '',
           f'{len(models)} 条原理论 · {sum(map(len, originals.values()))} 条蓝字摘录', '',
           '点击理论名回看蓝字，点击定义或定理查看源码。每行选一条代表定理。范围栏标明采用的解释，反例和可满足性证明也标在这里。', '',
           '证明只在对应条件下成立。不同期的猜想可以分别检验，不能默认它们同时成立。']
    previous = None
    for title, group in groups.items():
        if group != previous:
            out.extend(['', '## '+group, '', '| 原理论 | 定义 | 代表定理 | 形式化范围 |',
                        '|---|---|---|---|'])
            previous = group
        d, p, note = models[title]
        out.append(f'| [{title}](README.md#{headings[title]}) | {d} | {p} | {note} |')
    return '\n'.join(out)+'\n'


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    target = LIB / 'models.md'
    result = render()
    if args.check:
        if target.read_text(encoding='utf-8') != result:
            raise SystemExit('请运行 python3 scripts/models.py 更新对照表')
    else:
        target.write_text(result, encoding='utf-8')
    print(result.splitlines()[2])
