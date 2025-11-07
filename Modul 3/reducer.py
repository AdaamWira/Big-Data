#!/usr/bin/env python3
import sys
from itertools import groupby

def keyfunc(line):
    return line.split('\t',1)[0]

for key, group in groupby(sys.stdin, key=keyfunc):
    try:
        total = sum(int(line.split('\t',1)[1].strip()) for line in group)
        print(f"{key}\t{total}")
    except Exception:
        # skip malformed lines
        continue
