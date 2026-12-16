"""Search every available episode, keeping adjacent lines from both tracks."""
import argparse
import csv
import re
import sys

from fetch import DATA, IDS, select_ids


def contexts(rows, matches, radius):
    """Merge overlapping ranges so nearby hits share their context."""
    ranges = []
    for i in sorted(matches):
        a,b = max(0,i-radius), min(len(rows),i+radius+1)
        if ranges and ranges[-1][1]>=a:
            ranges[-1][1]=b
        else:
            ranges.append([a,b])
    for a,b in ranges:
        for i in range(a,b):
            yield ['命中' if i in matches else '上下文', *rows[i]]


def search(keys, patterns, speaker, radius):
    for key in keys:
        path=DATA/key/'context.tsv'
        if not path.is_file():
            continue
        with path.open(encoding='utf8',newline='') as f:
            reader=csv.reader(f,delimiter='\t')
            next(reader)
            rows=list(reader)
        matches={i for i,r in enumerate(rows) if (not speaker or speaker==r[3])
                 and any(p.search(r[5]) for p in patterns)}
        yield from contexts(rows,matches,radius)


def main():
    p=argparse.ArgumentParser(description='检索任意关键词，多个关键词按“或”匹配。输出为 TSV。')
    p.add_argument('terms',nargs='+')
    p.add_argument('-C','--context',type=int,default=2,help='保留前后各几条，默认 2 条')
    p.add_argument('-s','--speaker',choices=['折棒','原片'],help='仅限制命中行的来源')
    p.add_argument('-e','--episode',action='append',help='例如 043-044，可重复指定')
    p.add_argument('-E','--regex',action='store_true',help='以正则表达式匹配')
    args=p.parse_args()
    if args.context<0:
        p.error('上下文条数不能为负数')
    try:
        keys=select_ids(args.episode) if args.episode else IDS
        patterns=[re.compile(t if args.regex else re.escape(t),re.I) for t in args.terms]
    except (ValueError,re.error) as exc:
        p.error(str(exc))
    out=csv.writer(sys.stdout,delimiter='\t',lineterminator='\n')
    out.writerow(['类型','期号','开始','结束','来源','序号','字幕','视频定位'])
    out.writerows(search(keys,patterns,args.speaker,args.context))


if __name__=='__main__':
    try:
        main()
    except BrokenPipeError:
        pass
