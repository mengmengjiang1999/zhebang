"""Collect timestamped leads across episodes, without inferring plot facts."""
import csv
import re

from check import millis
from fetch import DATA, IDS

TOPICS = ('小沛环徐州运动', '时间流速不同论', '荀彧忠臣和反贼横跳', '新三国道有传送门')
XUN = re.compile('荀彧|荀文若|荀令君|文若')
SIDE = re.compile('忠臣|汉臣|忠于|反贼|跳反|跳忠|忠反|跳内|身份牌|忠心|谋反')
SPACE = re.compile('传送门|传送阵|空间跃迁|瞬间移动|瞬移|空间跳跃|穿梭时空')
TIME = re.compile('时间流速|时间流逝|时间不同步|时间流动|流速不[同一]|时间差异')


def collect(key):
    with (DATA/key/'context.tsv').open(encoding='utf8',newline='') as f:
        rows=list(csv.DictReader(f,delimiter='\t'))
    xs=[millis(r['开始']) for r in rows if XUN.search(r['字幕'])]
    for i,r in enumerate(rows):
        t=millis(r['开始'])
        text=r['字幕']
        labels=[]
        if '小沛' in text or re.search('环绕?徐州',text):
            labels.append(TOPICS[0])
        if TIME.search(text):
            labels.append(TOPICS[1])
        if XUN.search(text) or (SIDE.search(text) and any(abs(t-s)<45000 for s in xs)):
            labels.append(TOPICS[2])
        if SPACE.search(text):
            labels.append(TOPICS[3])
        for label in labels:
            yield [label,key,r['开始'],r['来源'],r['序号'],text,
                   rows[i-1]['来源']+'｜'+rows[i-1]['字幕'] if i else '',
                   rows[i+1]['来源']+'｜'+rows[i+1]['字幕'] if i+1<len(rows) else '',
                   r['视频定位'],f'{key}/context.tsv']


def main():
    hits=[]
    n=0
    for key in IDS:
        if (DATA/key/'context.tsv').is_file():
            hits.extend(collect(key))
            n+=1
    hits.sort(key=lambda r:TOPICS.index(r[0]))
    with (DATA/'topics.tmp').open('w',encoding='utf8',newline='') as f:
        writer=csv.writer(f,delimiter='\t',lineterminator='\n')
        writer.writerow(['检索主题','期号','开始','来源','序号','命中字幕','前一条','后一条','视频定位','对照稿'])
        writer.writerows(hits)
    (DATA/'topics.tmp').replace(DATA/'topics.tsv')
    print(n,'期，候选片段数',*[sum(r[0]==t for r in hits) for t in TOPICS])


if __name__=='__main__':
    main()
