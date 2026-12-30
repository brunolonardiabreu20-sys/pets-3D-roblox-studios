"""Reconstruct editable native Parts from the Blender object transforms, in studs."""
from pathlib import Path
from xml.etree import ElementTree as E
import sys,json,math
from copy import deepcopy

here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'tools'))
from gallery import export,named
scratch=here/".build"
names="Bristle Cinder Folio Munch Cabana Onyx Geode Tempo Tonic Rime Tempest Caldera Atoll Halo Hatch".split()
eye=[(0,1.97,.35),(.8,2.35,.5),(0,2.64,.35),(0,2.87,.24),(0,3.04,.17),(0,1.73,.26),(0,2.3,0),(0,2.64,.35),(0,3.44,.22),(0,2.29,-.05),(0,3.61,.21),(0,3.3,.76),(0,3.39,-1.04),(0,3.24,0),(0,3.13,0)]
details=[(0,1.9,1.72),(0,2.65,1.95),(0,2.84,1.37),(0,3.18,.181),(0,2.02,1.36),(0,1.68,2.59),(0,1.83,1.62),(0,2.887,1.22),(0,3.778,1.545),(0,2.085,2.36),(0,5.152,1.236),(0,3.969,1.616),(0,3.219,1.316),(0,2.834,1.728),(0,4.271,.758)]
I=[1,0,0,0,1,0,0,0,1]
def item(kind,n):
    a=E.Element('Item',{'class':kind})
    E.SubElement(a,'Properties')
    prop(a,'string','Name',n)
    return a
def prop(a,k,n,val):
    node=E.SubElement(a.find('Properties'),k,name=n)
    if val is not None:node.text=str(val)
    return node
def put(node,tags,values):
    for k,x in zip(tags.split(),values):
        assert math.isfinite(x)
        E.SubElement(node,k).text=format(x,'.9g')
def pose(node,xyz,r=I):
    put(node,"X Y Z R00 R01 R02 R10 R11 R12 R20 R21 R22",list(xyz)+r)
def group(n,p):
    g=item("Model",n)
    prop(g,'bool','NeedsPivotMigration','false')
    pose(E.SubElement(prop(g,'OptionalCoordinateFrame','WorldPivotData',None),'CFrame'),p)
    return g
def part(n,k,h,xyz,r,sz):
    assert min(sz)>.009 and k in ('Part','WedgePart')
    a=item(k,n)
    if k=='Part':prop(a,'token','shape',1)
    for key in ['CanCollide','CanTouch','CanQuery','Anchored','CastShadow']:
        prop(a,'bool',key,'true' if key in ('Anchored','CastShadow') else 'false')
    prop(a,'token','Material',272)
    for s in ['Top','Bottom']:prop(a,'token',s+'Surface',0)
    prop(a,'Color3uint8','Color3uint8',int('ff'+h,16))
    pose(prop(a,'CoordinateFrame','CFrame',None),xyz,r)
    put(prop(a,'Vector3','size',None),'X Y Z',sz)
    return a
def build():
    (here/'models').mkdir(exist_ok=True)
    template=E.parse(here.parent/'Facets'/'Facets.rbxlx')
    world=template.find("Item[@class='Workspace']")
    for ob in world.findall('Item'):
        if ob.get('class')!='Camera':world.remove(ob)
    old=world.find("Properties/Ref[@name='CurrentCamera']")
    if old is not None:world.find("Properties").remove(old)
    ref=E.parse(here.parent/'Facets'/'Facets.rbxlx').find("Item[@class='Workspace']")
    stage=group('Stage',(0,0,0))
    for child in named(ref,"StudioSweep").findall("Item"):
        n=child.findtext("Properties/string[@name='Name']")
        if n not in ('Floor5','Curve5','Backdrop5'):continue
        child.find("Properties/Vector3[@name='size']/X").text='212'
        p=child.find("Properties/CoordinateFrame[@name='CFrame']/X")
        p.text='0'
        stage.append(child)
    assert len(stage)>3
    world.append(stage)
    roster=item('Folder','Roster')
    world.append(roster)
    meta=[]
    for ix,n in enumerate(names):
        data=json.loads((scratch/(n+'.json')).read_text())
        assert data['name']==n and data['index']==ix+1
        models={'Root':group(n,[0,0,0])}
        joints=[]
        for name,(pivot,r,move,parent,arc) in data["joints"].items():
            if parent is None:continue
            models[name]=group(name,pivot)
            models[parent].append(models[name])
            rel=[x-y for x,y in zip(pivot,data["joints"][parent][0])]
            joints.append([name,parent,rel,r,move,arc])
        for label,parent,k,h,xyz,r,sz in data['parts']:
            models[parent].append(part(label,k,h,xyz,r,sz))
        root=models['Root']
        export(here/'models'/(n+'.rbxmx'),root)
        for p in root.iter('Properties'):
            x=p.find('CoordinateFrame/X')
            if x is None:x=p.find('OptionalCoordinateFrame/CFrame/X')
            x.text=format(float(x.text)+ix*35,'.9g')
        roster.append(root)
        meta.append(dict(name=n,title=data['title'],view=data['view'],target=eye[ix],near=details[ix],hero=data['hero'],joints=joints,count=len(data['parts']),tris=data['triangles'],materials=data['materials']))
    light=template.find("Item[@class='Lighting']")
    starter=item('StarterPlayer','StarterPlayer')
    scripts=item('StarterPlayerScripts','StarterPlayerScripts')
    starter.append(scripts)
    viewer=item('LocalScript','Prism')
    scripts.append(viewer)
    prop(viewer,'ProtectedString','Source',(here/'Viewer.client.luau').read_text())
    poses=item('ModuleScript','Library')
    prop(poses,'ProtectedString','Source','return game:GetService("HttpService"):JSONDecode([==['+json.dumps(meta,separators=(',',':'))+']==])')
    viewer.append(poses)
    server=template.find("Item[@class='ServerScriptService']")
    export(here/'Prism.rbxlx',world,light,starter,server)
    (here/'catalog.json').write_text(json.dumps(meta,indent=1))
if __name__=='__main__':build()
