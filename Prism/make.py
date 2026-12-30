"""Compile the fifteen designs to editable Blender meshes, then read Blender's
mesh transforms back into a portable native-part description for Roblox."""
import bpy, bmesh, math, sys, json, os, importlib
from mathutils import Vector as V, Matrix as M
from pathlib import Path
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
scratch=HERE/".build"
scratch.mkdir(exist_ok=True,parents=True)
D=HERE/"blend"
D.mkdir(exist_ok=True)
S=M(((1,0,0),(0,0,-1),(0,1,0)))
O=(0,0,0)
I=M.Identity(3)
names="Bristle Cinder Folio Munch Cabana Onyx Geode Tempo Tonic Rime Tempest Caldera Atoll Halo Hatch".split()
titles="Cactus hedgehog|Lava fox|Origami owl|Mimic chest|Beach hut crab|Saber-tooth tiger|Crystal scorpion|Clockwork hummingbird|Walking potion shop|Ice-armored rhino|Storm hydra|Volcano gorilla|Village whale|Eclipse fox|Dragon egg".split("|")
qa_root=os.environ.get("PRISM_QA_SCRIPTS")
if qa_root:
    sys.path.insert(0,qa_root)
def rot(r):
    if isinstance(r,M): return r
    x,y,z=map(math.radians,r)
    return M.Rotation(x,3,"X") @ M.Rotation(y,3,"Y") @ M.Rotation(z,3,"Z")
def axes(x,y,z): return M((x,y,z)).transposed()
def rgba(h):
    c=[int(h[j:j+2],16)/255 for j in (0,2,4)]
    return [v/12.92 if v<=.04045 else ((v+.055)/1.055)**2.4 for v in c]+[1]
def meshdata(typ,size):
    sx,sy,sz=[v*.5 for v in size]
    profile=[(-sy,-sz),(-sy,sz),(sy,sz)]
    if typ=="Part":profile.append((sy,-sz))
    n=len(profile)
    verts=[tuple(S@V((x,y,z))) for x in (-sx,sx) for y,z in profile]
    faces=[tuple(range(n)),tuple(reversed(range(n,n*2)))]
    for j in range(n):
        k=(j+1)%n
        faces.append((j,j+n,k+n,k))
    return verts,faces

class Kit:
    def __init__(self,i):
        self.i=i
        self.id=names[i-1]
        self.sc=bpy.context.scene
        self.col=bpy.data.collections.new(f"{i:02} | {self.id}")
        self.sc.collection.children.link(self.col)
        self.objects={}
        self.joints={}
        self.parts=[]
        self.mats={}
        self.view=(.34,.24,1)
        self.hero=0
        self.joint("Root",O,parent=None)
    def joint(self,name,pivot,rot=O,move=O,parent="Root",arc=O):
        assert name not in self.objects,name
        ob=bpy.data.objects.new(name,None)
        ob.empty_display_type='PLAIN_AXES'
        ob.empty_display_size=.15
        self.col.objects.link(ob)
        self.joints[name]=[tuple(pivot),tuple(rot),tuple(move),parent,tuple(arc)]
        self.objects[name]=ob
        delta=V(pivot)
        if parent:
            ob.parent=self.objects[parent]
            delta-=V(self.joints[parent][0])
        ob.location=S@delta
        if any(rot) or any(move) or any(arc):
            ob.rotation_mode='QUATERNION'
            prev=None
            for f in range(1,98,2):
                t=.5-.5*math.cos((f-1)*math.pi/48)
                ob.location=S@(delta+V(move)*t+V(arc)*(4*t*(1-t)))
                q=(S@globals()["rot"](V(rot)*t)@S.transposed()).to_quaternion()
                if prev and q.dot(prev)<0:q.negate()
                prev=q.copy()
                ob.rotation_quaternion=q
                ob.keyframe_insert("location",frame=f)
                ob.keyframe_insert("rotation_quaternion",frame=f)
    def add(self,n,c,size,h,r,g,typ):
        h=h.lstrip('#').upper()
        assert g in self.objects and len(h)==6 and min(size)>.002,(n,g,h,size)
        size=V([max(.01,d) for d in size])
        if h not in self.mats:
            mat=bpy.data.materials.new("Pigment "+h)
            mat.diffuse_color=rgba(h)
            mat.roughness=.71
            if mat.node_tree:
                for node in mat.node_tree.nodes:
                    if node.type=="BSDF_PRINCIPLED":
                        node.inputs["Base Color"].default_value=rgba(h)
                        node.inputs["Roughness"].default_value=.71
            self.mats[h]=mat
        geo=bpy.data.meshes.new(n)
        v,f=meshdata(typ,size)
        geo.from_pydata(v,[],f)
        geo.update()
        geo.materials.append(self.mats[h])
        uv=geo.uv_layers.new(name="Planar")
        for j,p in enumerate(geo.polygons):
            for k,idx in enumerate(p.loop_indices):
                u,vv=((0,0),(1,0),(1,1),(0,1))[k]
                uv.data[idx].uv=((j%3+.04+.92*u)/3,(j//3+.04+.92*vv)/2)
        ob=bpy.data.objects.new(n,geo)
        self.col.objects.link(ob)
        ob.parent=self.objects[g]
        ob.location=S@(V(c)-V(self.joints[g][0]))
        ob.rotation_mode='QUATERNION'
        ob.rotation_quaternion=(S@rot(r)@S.transposed()).to_quaternion()
        ob["native_shape"]=typ
        ob["label"]=n
        self.parts.append(ob)
    def box(self,name,center,size,color,rot=O,group="Root"):
        self.add(name,center,size,color,rot,group,"Part")
    def line(self,name,ptA,ptB,width,height,color,group="Root"):
        a,b=V(ptA),V(ptB)
        z=(b-a).normalized()
        up=V((0,1,0)) if abs(z.y)<.9999 else V((0,0,1))
        x=up.cross(z).normalized()
        self.box(name,(a+b)*.5,(width,height,(a-b).length),color,axes(x,z.cross(x),z),group)
    def wedge(self,n,p,y,z,h,w,color,d,g):
        y,z=y.normalized(),z.normalized()
        self.add(n,p+(y*h-z*w)*.5,(d,h,w),color,axes(y.cross(z),y,z),g,"WedgePart")
    def tri(self,name,ptA,ptB,ptC,color,depth=.12,group="Root"):
        a,b,c=map(V,(ptA,ptB,ptC))
        for a,b,c in [(a,b,c),(b,c,a),(c,a,b)]:
            u,v=b-a,c-a
            if min(u.length,v.length)<.005:continue
            if abs(u.normalized().dot(v.normalized()))<1e-5:
                self.wedge(name,a,u,-v,u.length,v.length,color,depth,group)
                return
        a,b,c=max(((a,b,c),(b,c,a),(c,a,b)),key=lambda p:(p[1]-p[2]).length)
        axis=(c-b).normalized()
        p=b+axis*(a-b).dot(axis)
        for end in (b,c):
            if min((p-end).length,(a-p).length)>.005:
                self.wedge(name,p,a-p,p-end,(a-p).length,(p-end).length,color,depth,group)
    def cut(self,name,center,size,color,bevel,rot=O,group="Root"):
        w,h,d=size
        r=min(bevel,w*.485,h*.485)
        R=globals()["rot"](rot)
        self.box(name,center,(w-r*2,h,d),color,R,group)
        for s in (-1,1):
            self.box(name+"Side",V(center)+R@V((s*(w-r)*.5,0,0)),(r,h-2*r,d),color,R,group)
            for t in (-1,1):
                p=V(center)+R@V((s*(w*.5-r),t*(h*.5-r),0))
                self.wedge(name+"Cut",p,R@V((0,t,0)),R@V((-s,0,0)),r,r,color,d,group)
    def read(self):
        self.sc.frame_set(1)
        bpy.context.view_layer.update()
        out=[]
        for ob in self.parts:
            w=ob.matrix_world
            xyz=S.transposed()@w.translation
            r=S.transposed()@w.to_3x3()@S
            sz=[max(v.co[k] for v in ob.data.vertices)-min(v.co[k] for v in ob.data.vertices) for k in (0,2,1)]
            out.append([ob["label"],ob.parent.name,ob["native_shape"],ob.data.materials[0].name.split()[1],list(xyz),[x for row in r for x in row],sz])
        return dict(index=self.i,name=self.id,title=titles[self.i-1],view=self.view,hero=self.hero,joints=self.joints,parts=out)
    def finish(self):
        sc=self.sc
        sc.unit_settings.system="NONE"
        sc.name=self.id
        sc.render.fps=24
        sc.frame_start=1
        sc.frame_end=96
        sc.render.engine='BLENDER_WORKBENCH'
        sc.view_settings.view_transform='Standard'
        sc.timeline_markers.new("A",frame=1)
        sc.timeline_markers.new("Half",frame=25)
        sc.timeline_markers.new("B",frame=49)
        data=self.read()
        corners=[o.matrix_world@V(c) for o in self.parts for c in o.bound_box]
        low,high=[V([fn(c[i] for c in corners) for i in range(3)]) for fn in (min,max)]
        data.update(bounds=[list(low),list(high)],triangles=sum(len(o.data.loop_triangles) for o in self.parts),materials=len(self.mats))
        if qa_root:
            import qa_check
            q=qa_check.run(objects=[o.name for o in self.parts],profile="roblox",eps=.00008,tol=.035)
            (scratch/(self.id+"-qa.json")).write_text(json.dumps(q,default=str))
            print(self.id,len(self.parts),data['triangles'],len(q["errors"]),"errors",len(q['warnings']),"warnings",flush=True)
        (scratch/(self.id+".json")).write_text(json.dumps(data,default=list))
        sc.frame_set(1+int(round(48*math.acos(1-2*self.hero)/math.pi)))
        for a in bpy.context.screen.areas:
            if a.type=='VIEW_3D':
                a.spaces.active.overlay.show_overlays=False
                sh=a.spaces.active.shading
                sh.color_type='MATERIAL'
                sh.light="STUDIO"
                sh.show_cavity=True
                reg=a.spaces.active.region_3d
                reg.view_location=(low+high)*.5
                reg.view_distance=(high-low).length*1.24
                reg.view_rotation=(-(S@V(self.view))).to_track_quat('-Z','Y')
                reg.view_perspective='ORTHO'
        # Keep the artist's local file-browser directory out of shared models.
        for screen in bpy.data.screens:
            for area in screen.areas:
                for space in area.spaces:
                    if space.type == "FILE_BROWSER" and space.params:
                        # The saved UI struct also contains bytes after the terminator.
                        space.params.directory = b"/" * max(128, len(space.params.directory))
                        space.params.directory = b"//"
        result=bpy.ops.wm.save_as_mainfile(filepath=str(D/(self.id+'.blend')),compress=True)
        if "FINISHED" not in result:
            raise RuntimeError(f"Could not save {self.id}")

if __name__=="__main__":
    ix=sys.argv[sys.argv.index('--')+1:] if '--' in sys.argv else []
    for i in map(int,ix or range(1,16)):
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.context.preferences.filepaths.save_version=0
        kit=Kit(i)
        module="easy" if i<=5 else "machines" if i in (9,15) else "beasts" if i<=10 else "legend"
        getattr(importlib.import_module(module),f"pet{i:02}")(kit)
        kit.finish()
