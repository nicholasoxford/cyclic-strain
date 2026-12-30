"""Deliberately damage temporary copies. A clean rejection is required in each case."""
from pathlib import Path
from tempfile import TemporaryDirectory
from shutil import copytree
import sys,subprocess,json
base = Path(__file__).resolve().parent.parent
def reject(root,argv,reason):
    z=subprocess.run([sys.executable,"-B"]+argv,cwd=root,capture_output=True,text=True)
    if z.returncode==0 or reason not in z.stderr:
        raise RuntimeError((argv,z.returncode,z.stderr[-500:]))
    print("Rejected:",reason)
with TemporaryDirectory(dir=base) as tmp:
    root=Path(tmp)/'bad'
    copytree(base/'checks',root/'checks')
    copytree(base/'lean',root/'lean',ignore=lambda path, names: [n for n in names if not n.endswith('.lean')])
    reject(root,['-O','checks/verify.py'],"Assertions must be enabled")
    data=root/'checks/data/spring.json'
    original=json.loads(data.read_text())
    def mutate(fn):
        t=json.loads(json.dumps(original))
        fn(t)
        data.write_text(json.dumps(t))
    mutate(lambda d:d['potentials'].__setitem__(1,308375157))
    reject(root,['checks/verify.py','--finite-only'],"assert maximum <= cap")
    reject(root,['checks/emit.py'],"Tables.lean differs")
    mutate(lambda d:d['prices'].__setitem__("000000",10**9))
    reject(root,['checks/verify.py','--finite-only'],"assert 100*r <= total")
    mutate(lambda d:d['law'].__setitem__(11,1))
    reject(root,['checks/verify.py','--finite-only'],"assert all(law[2+i]")
    # This one is below the continuous price while the integer inequality gets easier.
    mutate(lambda d:d['prices'].__setitem__("000102",0))
    print("original price",original['prices']["000102"])
    reject(root,["checks/verify.py"],"ArithmeticError:")
print("All negative controls passed.")
