"""Open each saved .blend and confirm the individual meshes and loop.
Run with blender -b --factory-startup --python-exit-code 1 -P check_blends.py.
"""
from pathlib import Path
import bpy,json
root=Path(__file__).resolve().parent
for spec in json.loads((root/'catalog.json').read_text()):
    name=spec['name']
    assert 'FINISHED' in bpy.ops.wm.open_mainfile(filepath=str(root/'blend'/(name+'.blend')))
    sc=bpy.context.scene
    parts=[o for o in sc.objects if o.type=='MESH']
    assert len(parts)==spec['count']
    assert sum(len(o.data.loop_triangles) for o in parts)==spec['tris']
    for o in parts:
        assert len(o.data.uv_layers)==1 and len(o.data.materials)==1
        assert o['native_shape'] in ('Part','WedgePart')
    def frames(t):
        sc.frame_set(t)
        return [v for o in parts for row in o.matrix_world for v in row]
    a=frames(1)
    b=frames(49)
    end=frames(97)
    drift=max(abs(x-y) for x,y in zip(a,end))
    assert drift<.00015 and max(abs(x-y) for x,y in zip(a,b))>.003
    print(name,'OK',len(parts),'meshes, loop error',drift,flush=True)
