"""Render actual Blender models as a five-by-three orthographic proof."""
import bpy,sys,json,math
from pathlib import Path
from mathutils import Vector as V,Matrix as M
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from make import names,scratch,S,rgba
bpy.ops.wm.read_factory_settings(use_empty=True)
sc=bpy.context.scene
sc.render.engine="BLENDER_WORKBENCH"
sc.view_settings.view_transform="Standard"
sc.view_settings.exposure=1.04
sh=sc.display.shading
sh.light='STUDIO'
sh.color_type='MATERIAL'
sh.show_cavity=True
sh.cavity_type='WORLD'
sh.curvature_ridge_factor=.65
sh.cavity_valley_factor=.65
sh.cavity_ridge_factor=.4
sh.show_specular_highlight=False
sh.show_object_outline=False
sh.show_shadows=False
sc.display.render_aa='16'
sc.render.resolution_x=2050
sc.render.resolution_y=1230
sc.render.resolution_percentage=100
cam=bpy.data.cameras.new("Front")
cam.type='ORTHO'
cam.ortho_scale=50
sc.camera=bpy.data.objects.new("Proof",cam)
sc.collection.objects.link(sc.camera)
sc.camera.location=(0,-35,0)
sc.camera.rotation_euler=(math.pi/2,0,0)
def panel(i,x,z):
    col=['AFEBD9','FFE2B7','C4DEFC','EDD7FA','B9EBF5','DDD7FE','B7E9EE','FFD9E1','C5F2D7','DAD3FF','B8D6FB','FFCFA9','B6F4E3','FFD4ED','FFDFAA'][i]
    mat=bpy.data.materials.new("Backdrop")
    mat.diffuse_color=rgba(col)
    mesh=bpy.data.meshes.new("Card")
    mesh.from_pydata([(x-5,12,z-5),(x+5,12,z-5),(x+5,12,z+5),(x-5,12,z+5)],[],[(0,1,2,3)])
    mesh.materials.append(mat)
    sc.collection.objects.link(bpy.data.objects.new("Backdrop",mesh))
for i,n in enumerate(names):
    x=(i%5-2)*10
    z=(1-i//5)*10
    panel(i,x,z)
    data=json.loads((scratch/(n+'.json')).read_text())
    with bpy.data.libraries.load(str(HERE/'blend'/(n+'.blend'))) as (src,dst):dst.collections=src.collections[:1]
    col=dst.collections[0]
    sc.collection.children.link(col)
    sc.frame_set(1+round(math.acos(1-2*data['hero'])*48/math.pi))
    bpy.context.view_layer.update()
    view=V(data['view'])
    if n=='Onyx':view=V((1.32,.35,1))
    if n=='Cinder':view=V((.476,.198,1))
    if n=='Tempo':view=V((.47,.55,1))
    if n=='Halo':view=V((.08,.117,1))
    R=(M.Rotation(math.pi/2,3,'X') @ (-(S@view)).to_track_quat('-Z','Y').to_matrix().transposed())
    meshes=[o for o in col.all_objects if o.type=='MESH']
    mats=[R.to_4x4()@o.matrix_world for o in meshes]
    pts=[cf@v.co for o,cf in zip(meshes,mats) for v in o.data.vertices]
    lo,hi=[V([fn(v[j] for v in pts) for j in range(3)]) for fn in (min,max)]
    k=8.95/max((hi-lo).x,(hi-lo).z)
    for o,w in zip(meshes,mats):
        o.parent=None
        o.matrix_world=M.Translation(V((x,0,z))-(lo+hi)*(.5*k))@M.Scale(k,4)@w
    # Empties are excluded automatically by the Workbench camera.
sc.render.filepath=str(HERE/'Prism.png')
sc.render.image_settings.file_format='PNG'
bpy.ops.render.render(write_still=True)
if "inspect" in sys.argv:
    import review_shots
    for mode in ['random','wire']:
        review_shots.run(objects=[o.name for o in sc.objects if o.type=='MESH' and not o.name.startswith('Backdrop')],views=['front','three_quarter','back'],res=700,mode=mode,out=str(scratch/(mode+'.png')))
