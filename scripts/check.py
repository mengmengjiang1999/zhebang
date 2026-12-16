"""Verify time order, episode ownership, and exact agreement of SRT and TSV."""
import argparse
import csv
import re
import sys

from fetch import INDEX, IDS, DATA, select_ids

STAMP = re.compile(r'(\d\d):([0-5]\d):([0-5]\d),(\d{3})')
TRACKS = {'blue':'折棒', 'white':'原片'}
HEADER = ['期号','开始','结束','来源','序号','字幕','视频定位']


def millis(raw):
    h,m,s,ms = map(int, STAMP.fullmatch(raw).groups())
    return ((h*60+m)*60+s)*1000+ms


def read_srt(path, limit):
    blocks = path.read_text(encoding='utf-8').strip().split('\n\n')
    previous = 0
    for index, block in enumerate(blocks,1):
        n, stamps, text = block.splitlines()
        a,b = stamps.split(' --> ')
        if n != str(index) or not text.strip() or '\ufffd' in text:
            raise ValueError(f'{path.name} #{index} invalid text or number')
        if not previous<=millis(a)<millis(b)<=limit:
            raise ValueError(f'{path.name} #{index} invalid time {stamps}')
        previous=millis(b)
        yield a,b,n,text


def check_episode(row):
    key=row['id']
    folder=DATA/key
    expected=[]
    counts=[]
    for track,label in TRACKS.items():
        cues = list(read_srt(folder/(track+'.srt'), (int(row['duration'])+2)*1000))
        counts.append(len(cues))
        for a,b,n,text in cues:
            expected.append([key,a,b,label,n,text,row['url']+'?t='+str(millis(a)//1000)])
    expected.sort(key=lambda line:(line[1],line[3]=='折棒'))
    with (folder/'context.tsv').open(encoding='utf8',newline='') as f:
        tsv=csv.reader(f,delimiter='\t')
        if next(tsv)!=HEADER or list(tsv)!=expected:
            raise ValueError('context.tsv and SRT differ')
    return counts


def check(args):
    with INDEX.open(encoding='utf8') as f:
        rows=list(csv.DictReader(f,delimiter='\t'))
    if [r['id'] for r in rows]!=IDS:
        raise ValueError('episode order or coverage')
    for name in ['bvid','aid','cid']:
        if len(set(r[name] for r in rows))!=len(rows):
            raise ValueError('duplicate '+name)
    keys=select_ids(args.episodes) if args.episodes else IDS
    checked = blue = white = 0
    failed=[]
    for row in rows:
        key=row['id']
        if key not in keys:
            continue
        if args.available and not (DATA/key/'context.tsv').exists():
            continue
        try:
            if row['url']!='https://www.bilibili.com/video/'+row['bvid']+'/':
                raise ValueError('unexpected video URL')
            b,w=check_episode(row)
            blue+=b
            white+=w
            checked+=1
            if min(b,w)<20:
                print(f'{key} short track: {b} / {w}',file=sys.stderr)
        except (OSError,ValueError,AttributeError,StopIteration) as exc:
            failed.append(key)
            if len(failed)<=6:
                print(key,exc,file=sys.stderr)
    print(f'{checked}/{len(keys)} 期通过。折棒 {blue} 条，原片 {white} 条，合计 {blue+white} 条。')
    if failed:
        print('失败期号', *failed,file=sys.stderr)
    return int(bool(failed) or checked==0)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('episodes',nargs='*')
    p.add_argument('--available',action='store_true',help='only check finished episodes')
    sys.exit(check(p.parse_args()))
