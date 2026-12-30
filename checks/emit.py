"""Deterministic encoding of the JSON integers as Lean literals."""
import json
import sys
from pathlib import Path

root = Path(__file__).resolve().parent

def vector(v):
    return "#[\n    " + ",\n    ".join(", ".join(map(str,v[j:j+10])) for j in range(0,len(v),10)) + "]"

def render(key):
    d = json.loads((root/"data"/(key+".json")).read_text("ascii"))
    law, pot = d["law"], d["potentials"]
    lines = ["def "+key+" : Table :=",
             "  { wp := %d, wm := %d, cap5 := %d, cap7 := %d," % (*law[:2],*pot[:2])]
    for label, v in [("lin",law[2:20]),("quad",law[20:]),("prices",[d["prices"][k] for k in sorted(d["prices"])]),
                     ("words",pot[2:92]),("edge",pot[92:])]:
        lines.append("    "+label+" := "+vector(v)+("," if label != "edge" else " }"))
    # Each 27-entry block is a separate kernel declaration.
    def join(items):
        if len(items) == 1:
            return items[0]
        mid = len(items)//2
        return "(merge "+join(items[:mid])+" "+join(items[mid:])+")"
    proofs = []
    for tag, f, count in [('F','faceOK '+key,729),('P','linkOK '+key+' 5 2 '+key+'.cap5',243),
                          ('M','linkOK '+key+' 7 0 '+key+'.cap7',2187)]:
        names = []
        lines.append("")
        for a in range(0,count,27):
            name = key+tag+str(a//27)
            names.append(name)
            lines.append(f"private theorem {name} : Span ({f}) {a} {a+27} :=")
            lines.append(f"  segment ({f}) {a} (by decide +kernel)")
        proofs.append("complete "+join(names))
    lines += ["", "theorem "+key+"Valid : Valid "+key+" :=", "  ⟨"+",\n   ".join(proofs)+"⟩",""]
    return "\n".join(lines)

text = "\n".join(["-- Generated from checks/data by checks/emit.py. See AUDIT.md for trust assumptions.",
                  "import Cyclic", "namespace Cyclic","set_option maxRecDepth 4096",
                  "set_option maxHeartbeats 800000","",render("spring"),render("universal"),render("lengths"),render("shear"),"end Cyclic",""])
out = root.parent/"lean"/"Tables.lean"
if sys.argv[1:] == ["--write"]:
    out.write_bytes(text.encode("utf-8"))
elif sys.argv[1:]:
    raise SystemExit("usage: emit.py [--write]")
elif out.read_bytes() != text.encode("utf-8"):
    raise SystemExit("Tables.lean differs from the JSON witnesses")
else:
    print("Lean literals match all JSON witnesses byte for byte.")
