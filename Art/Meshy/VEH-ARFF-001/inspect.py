import bpy,sys,pathlib,math
from mathutils import Matrix,Vector
d=pathlib.Path(sys.argv[-1])
s=bpy.context.scene
for o in list(s.objects):s.collection.objects.unlink(o) if o.name in s.collection.objects else setattr(o,'hide_render',True)
names=['A-7.5','B-T3','C-T2.5'] if not (d/'D-Textured.glb').exists() else ['D-Textured']
for k,n in enumerate(names):
 bpy.ops.import_scene.gltf(filepath=str(d/(n+'.glb')))
 bpy.context.view_layer.update()
 ob=next(o for o in bpy.context.selected_objects if o.type=='MESH')
 mat=ob.matrix_world.copy()
 if ob.dimensions.y>ob.dimensions.x:mat=Matrix.Rotation(math.pi/2,4,'Z')@mat
 pts=[mat@Vector(p) for p in ob.bound_box]
 lo=Vector([min(p[i] for p in pts) for i in range(3)])
 hi=Vector([max(p[i] for p in pts) for i in range(3)])
 sc=11/(hi.x-lo.x)
 print('CHECK',n,len(ob.data.polygons),list((hi-lo)*sc),len(ob.data.uv_layers),len(ob.data.materials))
 for col,angle in enumerate([0,-math.pi/2]):
  obj=ob if col==0 else ob.copy()
  if col:s.collection.objects.link(obj)
  obj.matrix_world=Matrix.Translation(((col-.5)*12,((len(names)-1)*.5-k)*5,0))@Matrix.Rotation(angle,4,'X')@Matrix.Scale(sc,4)@Matrix.Translation(-(hi+lo)*.5)@mat
bpy.ops.object.camera_add(location=(0,0,30))
s.camera=bpy.context.object
s.camera.data.type='ORTHO'
s.camera.data.ortho_scale=24
s.render.engine='CYCLES'
s.cycles.samples=3
s.cycles.use_denoising=False
s.world.use_nodes=True
s.world.node_tree.nodes.get('Background').inputs[0].default_value=(.52,.55,.6,1)
bpy.ops.object.light_add(type='SUN',rotation=(.6,-.65,0))
bpy.context.object.data.energy=3
s.render.resolution_x=1440
s.render.resolution_y=300*len(names)
s.render.resolution_percentage=100
s.render.filepath=str(d/('Comparison.png' if len(names)>1 else 'Texture-check.png'))
bpy.ops.render.render(write_still=True)
