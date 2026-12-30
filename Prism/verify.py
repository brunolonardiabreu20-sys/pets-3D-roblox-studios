"""Check the offline collection. Run after exporting and taking the Studio screenshots."""
from pathlib import Path
from xml.etree import ElementTree as ET
import json,re,math,hashlib
from collections import Counter
root=Path(__file__).resolve().parent
catalog=json.loads((root/"catalog.json").read_text())
checks=json.loads((root/"evidence.json").read_text())
html=(root/"index.html").read_text(encoding="utf-8")
gallery=ET.parse(root/'Prism.rbxlx')
def prop(o,n): return o.findtext(f"Properties/*[@name='{n}']")
def child(o,n):
    a=[x for x in o.findall("Item") if prop(x,"Name")==n]
    assert len(a)==1,n
    return a[0]
library=child(gallery.find("Item[@class='Workspace']"),"Roster")
scripts={prop(o,"Name"):prop(o,"Source") for o in gallery.iter("Item") if o.get("class") in ("Script","LocalScript","ModuleScript")}
assert scripts["Prism"]==(root/"Viewer.client.luau").read_text(encoding="utf-8")
assert json.loads(scripts["Library"].split("[==[")[1].split("]==]")[0])==catalog
assert len(catalog)==15
blobs=set()
counts=Counter()
for i,spec in enumerate(catalog):
    n=spec['name']
    assert (root/"blend"/(n+".blend")).stat().st_size>12000
    file=ET.parse(root/"models"/(n+".rbxmx"))
    a=list(file.find('Item').iter('Item'))
    b=list(child(library,n).iter('Item'))
    assert len(a)==len(b)
    pieces=tris=0
    for p,q in zip(a,b):
        typ=p.get('class')
        assert typ==q.get("class") and typ in ("Model","Part","WedgePart")
        assert prop(p,'Name')==prop(q,'Name')
        if typ!="Model":
            counts[typ]+=1
            pieces+=1
            tris+=12 if typ=='Part' else 8
            for o in (p,q):
                assert typ=='WedgePart' or prop(o,'shape')=='1'
                assert prop(o,'Anchored')=='true'
                assert all(prop(o,k)=='false' for k in ('CanCollide','CanQuery','CanTouch'))
            assert prop(p,'Color3uint8')==prop(q,'Color3uint8')
            assert ET.tostring(p.find("Properties/Vector3"))==ET.tostring(q.find("Properties/Vector3"))
        path="Properties/"+("OptionalCoordinateFrame/CFrame" if typ=="Model" else "CoordinateFrame")
        for x,y in zip(p.find(path),q.find(path)):
            assert abs(float(x.text)+(35*i if x.tag=='X' else 0)-float(y.text))<1e-5
    assert pieces==spec["count"]==checks["checks"]["results"][n]["parts"]
    assert tris==spec["tris"]
    for d in (5,20,50):
        shot=checks["captures"][f"{n}-{d}"]
        assert abs(shot["dist"]-d)<1e-3 and shot['parts']==pieces
    assert max(map(abs,map(float,checks['fit']['results'][n].split())))<1
    print(n,pieces,tris)
for x in re.findall(r'(?:href|src)="([^"]+)"',html):
    if not x.startswith("#"):assert (root/x).is_file(),x
for key in checks['captures']:
    photo=(root/"media"/(key+".jpg")).read_bytes()
    assert photo.startswith(b'\xff\xd8') and photo.endswith(b'\xff\xd9')
    blobs.add(hashlib.sha256(photo).digest())
assert len(blobs)==73
print("PASS",counts,len(blobs),"distinct Studio shots")
