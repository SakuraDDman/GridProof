"""Exact queries without rerunning the transfer. See near.py --export."""
import argparse
from pathlib import Path
import json
from math import comb
def load():
    data=json.loads(Path(__file__).with_name("levels.json").read_text(encoding="utf8"))
    return {(x["level"],x["residue"]):x for x in data}

def count(rows,n,j=0):
    if n<1 or (j,n%10) not in rows:
        raise ValueError("Use positive width and a level available in levels.json.")
    row=rows[j,n%10]
    b=row["base"]
    if n<b:
        return row["earlier"][(n-1)//10]
    return sum(c*comb((n-b)//10,i) for i,c in enumerate(row["coeff"]))

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("width",type=int)
    parser.add_argument("level",type=int,nargs="?",default=0)
    args=parser.parse_args()
    print(count(load(),args.width,args.level))
