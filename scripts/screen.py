"""Rebuild the blue-track candidate index. Matching a topic is not proof."""
import argparse
import csv
import re
import tempfile
from collections import Counter
from pathlib import Path

from check_evidence import ROOT, anchors

# Overlapping themes are intentional. A line can concern two different models.
TOPICS = {
    'Readings': '伤亡人数|耳语|负负得正|祁山.*五丈原|贴在一块',
    'Pace': '行军速度|日行|一日行军|星夜赶路|龟速',
    'Casting': '打工|兼职|转正|化身|唐小虎|孙乾.*演',
    'Scenes': '长乐宫|异次元|零帧起手|时间长河|醉酒状态|醉酒无法选中|概念级.*嗅觉|嗅觉.*概念级|无法选中|不可选中|一律视为恳求',
    'Assembly': '虚空诸[侯候]|路反贼|全员反贼|路诸侯|标袁绍|界袁绍|一个韩馥',
    'Traits': '降智光环|降智蛊惑|自愈|金刚狼|代演|寿命折损|青春永驻|逆生长|返老还童|血条颜色|汉化补丁',
    'Relics': '三足鼎立|缺失任何一足|天下.*崩塌|世界.*崩坏|伪人|印绶|沟通阴阳|对抗天意|重返巅峰|一计害三贤|神器谱|专属声效',
    'Echoes': '轮回|亡灵骑|残影烙印|续命|江东.*时间|脱身|记忆碎片|前世记忆|个人任务|刮目相看|制衡出来',
    'Characters': '双开|变身|分身术|千里眼|顺风耳|换皮|薛定谔|老实人光环|金身无敌|被动技能|义绝|技能.*触发',
    'Claims': '天子贬值|坐观成败|渔翁得利|自动跟随|耐久值|转职|必须.*掉血|帅旗.*神通|从不下山|谁说话他都听',
    'Signals': '箫声|玉箫|言灵|仪式|合唱团|蛐蛐|天意.*(?:化身|降临|现实|提醒)|天意.*(要求|收束)',
    'World': '传送门|国道|小沛.*徐州|环绕徐州|卫星城',
    'SpaceTime': '时间流速|时间跳跃|时间线跳跃|时间.*静止|流速不同|时区|季节同步|板块漂移|香炉|渭水.*领域|时空混乱',
    'Network': '瞬移|瞬间移动|传送|星夜.*加成|星夜.*速度|国道|空间扭曲',
    'Discoveries': '密谋|密谈|窃听|事不过三|无尽资源|荆益连携|移速加|附和|灵魂锁链|哀兵|骄兵|败兵|胜兵|elo',
    'Fate': '江东之主|天意|世界公告|仇恨|奴隶契约|大都督.*权限|功劳.*结算',
    'Cycles': '周目|天意傀儡|衔尾蛇|世界线|天意.*修正|世界意志|心灵控制|玉玺|天意之雨|时光酸雨|的卢|咒文',
    'Regions': '禁魔|光学隐身|伏兵机制|中立伏兵|水火无敌|火无敌|空间结界|镇魂曲|无法选中|曹氏兵法',
    'Conversion': '人体炼|炼成术|炼成之术|亡灵复活|复活术|身份牌|横跳|荀[彧或].*(反贼|忠臣)|兵符.*兑换',
    'Narrative': '锁定技|天意小纸条|龙套哥|触发关键词|星夜处|半人马|光合作用|时间删除|无缝衔接|诚实大厅|三体人交流|制式|专属触发',
    'Settlement': '哀气|骄气|生死不明|叠.*[Bb]uff|保底机制|仇恨|判定为.*败',
    'Providence': '侵蚀|先有果|先有了这个结果|灵魂锁链|天意护|观测天意|天意之力',
}
CUES = re.compile('定律|机制|法则|理论|新三学|新三.*设定|新三.*(?:规律|逻辑|特色|特性|传统|特点|只要|一律|凡是|必然|永远|普遍)|我发现.*新三|必定触发|特殊能力|专属能力|被动技能|因果律|世界规则|自动刷新|自动结算|特殊领域|隐藏技能|超能力|每次.*(?:触发|必|都)|锁定技|被动技|特异功能|自带.*光环|只要.*(?:立马|立刻|就能|必定|触发)|人均.*(?:有|会)|新三.*(?:特有|核心|铁律|底层)|特权|(?:设定|理论|规则|机制).*失效|独有.*技能|刷新|成语穿越|零帧起手|神功|异次元空间|天赋技|(?<!孙)权能|解锁.*技能|猜想|我.*新发现|底层逻辑|世界.*规律|概念级|世界收束|新三.*独有|人均.*体质|时间长河|时间线.*(?:平移|后移|截流)|天意.*(?:约束|束缚|要求)|独有.*规则')
PATTERNS = {k: re.compile(v,re.I) for k,v in TOPICS.items()}


def proof_index(directory):
    """Require every named theorem to occur once in the audit."""
    entries = []
    for path in sorted((ROOT/'Zhebang').glob('*.lean')):
        namespaces = []
        for lineno, line in enumerate(path.read_text(encoding='utf8').splitlines(), 1):
            if line.startswith('namespace '):
                namespaces.append(line.split()[1])
            elif line.startswith('end '):
                if namespaces.pop() != line.split()[1]:
                    raise ValueError((path, lineno))
            elif line.startswith('theorem '):
                name = '.'.join(namespaces + [line.split()[1]])
                entries.append((name.split('Zhebang.', 1)[1], path.name, lineno))
        if namespaces:
            raise ValueError(path)
    audited = re.findall(r'^#print axioms (\S+)', (ROOT/'Audit.lean').read_text(), re.M)
    if Counter(audited) != Counter(name for name, _, _ in entries):
        raise ValueError('Audit.lean 与定理名单不一致')
    with (directory/'proofs.tsv').open('w', encoding='utf8', newline='') as f:
        writer = csv.writer(f, delimiter='\t', lineterminator='\n')
        writer.writerow(['定理', 'Lean 文件', '行号'])
        writer.writerows(entries)
    print(f'{len(entries)} 条定理均列入审计')


def collect(directory):
    proof_index(directory)
    keys = {}
    for tag, ep, source, start, line in anchors:
        key = ep, source, start, line
        if key in keys:
            raise ValueError(key)
        keys[key] = tag
    modules = {}
    for p in sorted((ROOT/'Zhebang').glob('*.lean')):
        for tag in set(re.findall(r'#([a-zA-Z]+)', p.read_text(encoding='utf8'))):
            modules.setdefault(tag, []).append(p.stem)
    if set(keys.values()) != set(modules) or len(keys) != len(modules):
        raise ValueError('重复或未匹配的证据标记')
    with (ROOT/'data'/'index.tsv').open(encoding='utf8', newline='') as index:
        expected = [r[0] for r in list(csv.reader(index, delimiter='\t'))[1:]]
    actual = sorted((ROOT/'data').glob('*/context.tsv'))
    if sorted(expected) != [p.parent.name for p in actual]:
        raise ValueError('分集清单与扫描范围不同')
    with (directory/'coverage.tsv').open('w',encoding='utf8',newline='') as c, \
            (directory/'candidates.tsv').open('w',encoding='utf8',newline='') as f, \
            (directory/'sources.tsv').open('w',encoding='utf8',newline='') as e:
        coverage, candidates, sources = [csv.writer(x,delimiter='\t',lineterminator='\n') for x in (c,f,e)]
        coverage.writerow(['期号','扫描蓝字','候选蓝字','直接引用蓝字','仅提示词'])
        candidates.writerow(['期号','开始','命中主题（仅建议）','引用标记','前一条蓝字','蓝字','后一条蓝字','视频定位'])
        sources.writerow(['引用标记','Lean 模块','期号','开始','来源','原文','视频定位'])
        counts = Counter()
        for path in actual:
            ep = path.parent.name
            with path.open(encoding='utf8',newline='') as src:
                rows = list(csv.DictReader(src,delimiter='\t'))
            blue = []
            for r in rows:
                key = ep,r['来源'],r['开始'],r['字幕']
                tag = keys.pop(key,'')
                if tag:
                    sources.writerow([tag,','.join(modules[tag]),ep,r['开始'],r['来源'],r['字幕'],r['视频定位']])
                    counts['sources'] += 1
                if r['来源']=='折棒':
                    blue.append((r,tag))
            n = used = cue = 0
            for i,(r,tag) in enumerate(blue):
                line = r['字幕']
                topics = [k for k,p in PATTERNS.items() if p.search(line)]
                if not (tag or topics or CUES.search(line)):
                    continue
                n += 1
                used += bool(tag)
                cue += not (topics or tag)
                prev = blue[i-1][0]['字幕'] if i else ''
                after = blue[i+1][0]['字幕'] if i+1<len(blue) else ''
                candidates.writerow([ep,r['开始'],','.join(topics),tag,prev,line,after,r['视频定位']])
            coverage.writerow([ep,len(blue),n,used,cue])
            counts.update(episodes=1,blue=len(blue),selected=n,quoted=used,cues=cue)
        if keys:
            raise ValueError(list(keys.values()))
        print(dict(counts))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args = parser.parse_args()
    target = ROOT/'theories'
    with tempfile.TemporaryDirectory() as tmp:
        collect(Path(tmp))
        if not args.check:
            target.mkdir(exist_ok=True)
        for path in Path(tmp).iterdir():
            dest = target/path.name
            if args.check:
                if not dest.exists() or dest.read_bytes()!=path.read_bytes():
                    raise SystemExit(f'{dest.name} 需要重新生成')
            else:
                dest.write_bytes(path.read_bytes())
