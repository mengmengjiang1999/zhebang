"""Recognize each subtitle crop locally, keeping the two tracks distinct."""
import argparse
import csv
import gzip
import json
import re
import subprocess
import tempfile
import time
from pathlib import Path

from PIL import Image

from fetch import CACHE, DATA, INDEX, select_ids
from segment import FPS, SEGMENTS, TRACKS, images

LABELS = {'blue':'折棒', 'white':'原片'}
RESULTS = CACHE / 'lines'


def timestamp(frame):
    secs, frac = divmod(frame, FPS)
    return f'{secs//3600:02}:{secs//60%60:02}:{secs%60:02},{frac*1000//FPS:03}'


def recognize(key, vision):
    source = SEGMENTS/key
    entries = {}
    with tempfile.TemporaryDirectory(dir=CACHE) as d:
        for track in TRACKS:
            with gzip.open(source/(track+'.gz'),'rb') as f:
                for index,(a,b,w,h,raw) in enumerate(images(f)):
                    name = f'{track}-{index:05}.png'
                    entries[name] = {'track':track, 'start':a, 'end':b, 'width':w}
                    img = Image.frombytes('L',(w,h),raw)
                    img.resize((2*w,2*h), Image.Resampling.BICUBIC).save(Path(d)/name,compress_level=1)
        rows = subprocess.check_output([vision,d], timeout=420)
    for line in rows.splitlines():
        result = json.loads(line)
        record = entries[result['file']]
        if result.get('error'):
            raise RuntimeError(result['error'])
        if 'text' in record:
            raise ValueError('duplicate OCR output')
        record.update(text=result['text'].strip(), confidence=result['confidence'])
    if any('text' not in r for r in entries.values()):
        raise ValueError('missing OCR output')
    target = RESULTS / (key+'.jsonl')
    tmp = target.with_suffix('.tmp')
    with tmp.open('w',encoding='utf8') as f:
        for r in entries.values():
            print(json.dumps(r,ensure_ascii=False),file=f)
    tmp.replace(target)


def write(row):
    key = row['id']
    source = RESULTS/(key+'.jsonl')
    records = [json.loads(s) for s in source.read_text(encoding='utf8').splitlines()]
    with (DATA/'corrections.tsv').open(encoding='utf8', newline='') as f:
        edits = {(r['track'],int(r['start_ms']),r['ocr']):r['verified']
                 for r in csv.DictReader(f,delimiter='\t') if r['id']==key}
    for r in records:
        match = (r['track'],r['start']*1000//FPS,r['text'])
        if match in edits:
            r['text'] = edits[match]
    # Author typos are separate from OCR errors and apply only to verified
    # blue captions. The literal wording stays in typos.tsv for comparison.
    with (DATA/'typos.tsv').open(encoding='utf8', newline='') as f:
        typos = {(int(r['start_ms']),r['on_screen']):r['edited']
                 for r in csv.DictReader(f,delimiter='\t') if r['id']==key}
    for r in records:
        if r['track']=='blue':
            original = (r['start']*1000//FPS,r['text'])
            r['text'] = typos.get(original, r['text'])
    out = DATA/key
    out.mkdir(exist_ok=True)
    merged = []
    counts = []
    for track in TRACKS:
        cues = []
        for r in records:
            if r['track']!=track:
                continue
            text = ' '.join(r['text'].split())
            if not re.search(r'[\w\u3400-\u9fff]',text):
                continue
            a, b = r['start'], r['end']
            if (cues and a < cues[-1][1]) or not 0<=a<b<=(int(row['duration'])+2)*FPS:
                raise ValueError(f'{key} invalid time {a}..{b}')
            if cues and cues[-1][2]==text and a-cues[-1][1]<=2:
                cues[-1][1]=b
            else:
                cues.append([a,b,text])
        if not cues:
            raise ValueError(f'{key} no {track} subtitles')
        with (out/f'{track}.srt').open('w',encoding='utf8') as f:
            for i,(a,b,text) in enumerate(cues,1):
                f.write(f'{i}\n{timestamp(a)} --> {timestamp(b)}\n{text}\n\n')
                merged.append((a,b,track,i,text))
        counts.append(len(cues))
    # Sort original dialogue before commentary for simultaneous starts.
    with (out/'context.tmp').open('w',encoding='utf8',newline='') as f:
        tsv=csv.writer(f,delimiter='\t',lineterminator='\n')
        tsv.writerow(['期号','开始','结束','来源','序号','字幕','视频定位'])
        for a,b,track,n,text in sorted(merged,key=lambda v:(v[0], v[2]=='blue')):
            tsv.writerow([key,timestamp(a),timestamp(b),LABELS[track],n,text,
                          row['url']+'?t='+str(a//FPS)])
    (out/'context.tmp').replace(out/'context.tsv')
    return counts, len(records)-len(merged)


def run(args):
    with INDEX.open(encoding='utf8') as f:
        rows={r['id']:r for r in csv.DictReader(f,delimiter='\t')}
    RESULTS.mkdir(exist_ok=True)
    todo=dict.fromkeys(select_ids(args.episodes))
    failed=[]
    last=time.monotonic()
    while todo:
        for key in list(todo):
            if (DATA/key/'context.tsv').is_file() and not args.rewrite:
                del todo[key]
                continue
            if not (SEGMENTS/key).is_dir() and not (RESULTS/(key+'.jsonl')).exists():
                continue
            try:
                if not (RESULTS/(key+'.jsonl')).exists():
                    recognize(key,CACHE/args.vision)
                counts, dropped=write(rows[key])
                print(key,*counts,'empty/merged',dropped,flush=True)
            except Exception as exc:
                print(key,'ERROR',exc,flush=True)
                failed.append(key)
                if len(failed)>=3 and not (DATA/key/'context.tsv').is_file():
                    raise
            del todo[key]
            last=time.monotonic()
        if todo:
            if time.monotonic()-last>args.wait:
                break
            time.sleep(2)
    if failed or todo:
        raise SystemExit(f'Failed {failed}, unavailable {list(todo)}')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('episodes',nargs='+')
    p.add_argument('--vision',choices=['vision','vision-batch'],default='vision')
    p.add_argument('--rewrite',action='store_true',help='regenerate output from cached OCR')
    p.add_argument('--wait',type=int,default=0,help='wait for segmented episodes (seconds idle)')
    run(p.parse_args())
