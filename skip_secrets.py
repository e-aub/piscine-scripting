import os
from pathlib import Path
import sys

path = Path(sys.argv[1])
if not path.is_file() or not os.access(path, os.R_OK):
    exit(1)

with path.open("r") as inp:
    lines = inp.readlines()

filtered_lines = [l for l in lines if "pineapple" not in l]
with open("out.txt", "w") as out:
    out.writelines(filtered_lines)
