import bpy,sys,pathlib,math
from mathutils import Matrix,Vector
d=pathlib.Path(sys.argv[-1])
s=bpy.context.scene
for o in list(s.objects):s.collection.objects.unlink(o) if o.name in s.collection.objects else setattr(o,'hide_render',True)
names=['A-7.5','B-T3','C-T2.5','D-Textured']
for k,n in enumerate(names):
 bpy.ops.import_scene.gltf(filepath=str(d/(n+'.glb')))
 bpy.context.view_layer.update()
 ob=next(o for o in bpy.context.selected_objects if o.type=='MESH')
 mat=ob.matrix_world.copy()
 if ob.dimensions.y>ob.dimensions.x:mat=Matrix.Rotation(math.pi/2,4,'Z')@mat
 if k in [1,3] and (k==1 or ob.dimensions.y>ob.dimensions.x):mat=Matrix.Rotation(math.pi,4,'Z')@mat
 pts=[mat@Vector(p) for p in ob.bound_box]
 lo=Vector([min(p[i] for p in pts) for i in range(3)])
 hi=Vector([max(p[i] for p in pts) for i in range(3)])
 sc=11/(hi.x-lo.x)
 print('CHECK',n,len(ob.data.polygons),list((hi-lo)*sc),len(ob.data.uv_layers),len(ob.data.materials))
 if k<3:
  clay=bpy.data.materials.new('Clay')
  clay.diffuse_color=(.32,.41,.5,1)
  ob.data.materials.clear()
  ob.data.materials.append(clay)
 for col,angle in enumerate([0,-math.pi/2]):
  obj=ob if col==0 else ob.copy()
  if col:s.collection.objects.link(obj)
  obj.matrix_world=Matrix.Translation(((col-.5)*12,((len(names)-1)*.5-k)*5,0))@Matrix.Rotation(angle,4,'X')@Matrix.Scale(sc,4)@Matrix.Translation(-(hi+lo)*.5)@mat
bpy.ops.object.camera_add(location=(0,0,30))
s.camera=bpy.context.object
s.camera.data.type='ORTHO'
s.camera.data.ortho_scale=24
s.render.engine='CYCLES'
s.cycles.samples=12
s.cycles.use_denoising=True
s.world.use_nodes=True
s.world.node_tree.nodes.get('Background').inputs[0].default_value=(.09,.12,.16,1)
bpy.ops.object.light_add(type='SUN',rotation=(.6,-.65,0))
bpy.context.object.data.energy=2.3
s.render.resolution_x=1440
s.render.resolution_y=300*len(names)
s.render.resolution_percentage=100
s.render.filepath=str(d/'Review.png')
bpy.ops.render.render(write_still=True)
s.camera.location=(-6,-7.5,30)
for n in [35,70]:
 s.camera.data.ortho_scale=12
 s.render.resolution_x=round(n*12/11)
 s.render.resolution_y=round(n*5/11)
 s.render.filepath=str(d/('Overhead-'+str(n)+'px.png'))
 bpy.ops.render.render(write_still=True)
