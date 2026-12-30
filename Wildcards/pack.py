"""Build independent model files and a self-contained Studio gallery from a lab save."""
from copy import deepcopy
from pathlib import Path
from xml.etree import ElementTree as ET
import argparse
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "tools"))
from gallery import clean, named, export, KEEP, CLASSES

NAMES = ["Miso", "Captain", "Turbo", "Bonsai", "Quartz"]
CLASSES.update({"SpecialMesh", "PointLight", "BloomEffect"})
KEEP.update({"GeographicLatitude", "Scale", "MeshType", "Offset", "VertexColor", "Range", "Color", "Intensity", "Size", "Threshold", "Enabled", "Shadows"})

def folder(kind, name):
    obj = ET.Element("Item", {"class": kind})
    ET.SubElement(ET.SubElement(obj, "Properties"),"string",name="Name").text = name
    return obj

def script(kind, name, source):
    obj=folder(kind,name)
    ET.SubElement(obj.find("Properties"),"ProtectedString",name="Source").text=source
    return obj

def build(src, out):
    if out.exists():
        raise FileExistsError(out)
    (out/"models").mkdir(parents=True)
    data=ET.parse(src)
    w=data.find("Item[@class='Workspace']")
    lab=named(w, "WildcardLab")
    world=clean(w,False)
    ET.SubElement(world.find("Properties"),"bool",name="StreamingEnabled").text="false"
    world.append(clean(w.find("Item[@class='Camera']"),False))
    world.append(clean(named(w,"StudioSweep")))
    collection=folder("Folder","WildcardLab")
    world.append(collection)
    for i,name in enumerate(NAMES):
        model=clean(named(lab,name))
        collection.append(model)
        local=deepcopy(model)
        count=0
        for node in local.iter("Item"):
            cls=node.get("class")
            if cls in ("Part","WedgePart"):
                count+=1
                frame=node.find("Properties/CoordinateFrame[@name='CFrame']/X")
                assert node.findtext("Properties/bool[@name='Anchored']")=="true"
                assert node.findtext("Properties/bool[@name='CanCollide']")=="false"
            elif cls=="Model":
                frame=node.find("Properties/OptionalCoordinateFrame[@name='WorldPivotData']/CFrame/X")
            else:
                continue
            if frame is None: raise ValueError(cls+" missing transform")
            frame.text=format(float(frame.text)-120*i,".9g")
        export(out/"models"/(name+".rbxmx"),local)
        print(name,count,"BaseParts")
    light=data.find("Item[@class='Lighting']")
    lighting=clean(light,False)
    lighting.append(clean(named(light,"Pearl")))
    ET.SubElement(lighting.find("Properties"),"token",name="Technology").text="4"
    starter=folder("StarterPlayer","StarterPlayer")
    scripts=folder("StarterPlayerScripts","StarterPlayerScripts")
    starter.append(scripts)
    viewer=script("LocalScript","Showroom",(HERE/"Showroom.client.luau").read_text(encoding="utf-8-sig"))
    viewer.append(script("ModuleScript","Lineup",(HERE/"Lineup.luau").read_text(encoding="utf-8-sig")))
    scripts.append(viewer)
    server=folder("ServerScriptService","ServerScriptService")
    server.append(script("Script","Exhibit",'game:GetService("Players").CharacterAutoLoads = false'))
    export(out/"Wildcards.rbxlx",world,lighting,starter,server)

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("lab",type=Path)
    cli.add_argument("output",type=Path)
    a=cli.parse_args()
    build(a.lab,a.output)
