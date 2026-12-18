"""按字幕行生成计时和行军复核线索。"""
import argparse
from geography import ROOT, render

RULES = {
    '时钟': '流速|时间线|时间轴|时区|时差|同步|时间长河|时间过得|时间.{0,5}[快慢]|衰老|变老|转眼|顺延',
    '历法': '公元|建安|中平|章武|黄初|年号|去年|次年|开春|酷暑|寒冬|季节',
    '时长': r'[零一二两三四五六七八九十百千万半数几多余\d]+个?(?:昼夜|日|天|夜|月|年|时辰|小时|刻钟|岁)',
    '行程': r'日行|行军|脚程|星夜|马不停蹄|急行|奔袭|瞬移|传送门|龟速|赶路|往返|来回|[一二两三四五六七八九十百千万几多余\d]+里',
}
if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    dest = ROOT / 'observations' / 'chronology.tsv'
    content = render(RULES)
    if parser.parse_args().check:
        if dest.read_text() != content:
            raise SystemExit('请运行 python3 scripts/chronology.py 更新线索')
    else:
        dest.write_text(content)
