import bpy, math
from mathutils import Vector
from pathlib import Path
root=Path(__file__).resolve().parents[2]
M=bpy.ops.mesh
pi=math.pi
mats={}
def new():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    mats.clear()
    bpy.context.preferences.filepaths.save_version=0
def finish(c):
    o=bpy.context.object
    if c not in mats:
        m=bpy.data.materials.new(c)
        m.diffuse_color=tuple((int(c[i:i+2],16)/255)**2.2 for i in (0,2,4))+(1,)
        m.roughness=.8
        m.use_nodes=True
        shader=m.node_tree.nodes.get("Principled BSDF")
        shader.inputs["Base Color"].default_value=m.diffuse_color
        shader.inputs["Roughness"].default_value=.86
        mats[c]=m
    o.data.materials.append(mats[c])
    return o
def ball(p,r,c):
    M.primitive_uv_sphere_add(segments=16,ring_count=10,location=p)
    o=finish(c)
    o.scale=r
    for f in o.data.polygons:f.use_smooth=True
    return o
def box(p,d,c,b=.04):
    M.primitive_cube_add(size=1,location=p)
    o=finish(c);o.scale=d
    bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
    mod=o.modifiers.new('Soft edge','BEVEL')
    mod.width=b;mod.segments=3
    bpy.ops.object.modifier_apply(modifier=mod.name)
    return o
def rod(a,b,r,c,end=None):
    a,b=Vector(a),Vector(b)
    M.primitive_cone_add(vertices=10,radius1=r,radius2=r if end is None else end,depth=(a-b).length,location=(a+b)/2)
    o=finish(c);o.rotation_euler=(b-a).to_track_quat('Z','Y').to_euler()
    return o
def ring(p,r,w,c):
    M.primitive_torus_add(location=p,major_radius=r,minor_radius=w,major_segments=48,minor_segments=8,rotation=(pi/2,0,0))
    return finish(c)
def group(name,pivot=(0,0,0)):
    bpy.ops.object.select_all(action='DESELECT')
    for o in list(bpy.context.scene.objects):
        if not o.get('done'):
            o.select_set(True);bpy.context.view_layer.objects.active=o
    bpy.ops.object.join()
    o=bpy.context.object;o.name=name;o['done']=True
    bpy.ops.object.transform_apply(location=False,rotation=True,scale=True)
    bpy.context.scene.cursor.location=pivot
    bpy.ops.object.origin_set(type='ORIGIN_CURSOR')
def save(name,category):
    bpy.context.scene.cursor.location=(0,0,0)
    bpy.ops.object.select_all(action='SELECT')
    for area in bpy.context.screen.areas:
        if area.type=='VIEW_3D':
            area.spaces.active.shading.color_type='MATERIAL'
            area.spaces.active.region_3d.view_distance={'Mosquito':3.4,'Racket':3.5,'Swatter':3.5,'Fan':4,'Bed':7,'Hand':3}[name]
    bpy.ops.wm.save_as_mainfile(filepath=str(root/'source-assets/blender'/(name+'.blend')))
    bpy.ops.export_scene.gltf(filepath=str(root/'assets'/category/(name+'.glb')),export_format='GLB',export_animations=False)
ink='292039'; plum='483657'; cream='fff2cc'; red='ed5051'; gold='ffb745'; teal='39b9a8'; mint='9be8cc'
def sleeve():
    skin='e99466'
    rod((.21,0,-1.53),(.64,-.12,-2.5),.15,skin,.23)
    rod((.42,-.06,-2.01),(.78,-.14,-2.79),.259,red,.32)
    rod((.398,-.057,-1.96),(.45,-.064,-2.08),.285,cream)

def open_hand():
    new()
    sleeve()
    ball((.13,0,-1.42),(.233,.124,.32),'e99466')
    for i in range(4):
        x=.13+(i-1.5)*.105
        finger=ball((x,0,[-1.116,-1.08,-1.115,-1.17][i]),(.063,.084,[.205,.24,.21,.16][i]),'ffb582')
        finger.rotation_euler.y=(i-1.5)*.094
    ball((-.093,-.054,-1.36),(.098,.103,.214),'ffb582').rotation_euler.y=-.64
    group('Palm',(.13,0,-1.42))
    bpy.context.object.location=(0,0,0)
    save('Hand','characters')

open_hand()
if '--hand-only' in __import__('sys').argv:
    bpy.ops.wm.quit_blender()
else:
    new()
    ball((0,0,0),(.31,.39,.30),plum)
    ball((0,-.31,.04),(.33,.31,.34),ink)
    for i in range(5):
        r=.25-i*.026
        ball((0,.32+i*.147,-.06-i*i*.014),(r,.21,r),[gold,ink,red,ink,red][i])
    rod((0,-.47,-.035),(0,-1.26,-.32),.064,ink,.005)
    rod((0,-.55,-.064),(0,-.69,-.114),.065,gold,.055)
    for s in [-1,1]:
        x=s*.204
        ball((x,-.502,.102),(.208,.152,.226),cream)
        ball((x*.91,-.63,.09),(.104,.051,.138),red)
        ball((x*.88,-.67,.09),(.064,.029,.089),ink)
        ball((x*.88-.027,-.693,.134),(.026,.013,.032),cream)
        rod((.025*s,-.65,.205),(.402*s,-.57,.344),.049,ink,.025)
        rod((s*.13,-.27,.29),(s*.29,-.16,.59),.024,ink,.012)
        ball((s*.29,-.16,.59),(.043,)*3,gold)
        for i in range(3):
            a=(.15*s,.18*i-.16,-.08)
            b=((.58+.09*i)*s,.43*i-.43,-.09-.055*i)
            d=((.66+.14*i)*s,.65*i-.67,-.57+.06*i)
            rod(a,b,.036,ink,.027);rod(b,d,.027,ink,.012)
            ball(b,(.043,)*3,gold)
            ball(d,(.031,.064,.032),ink)
    group('Scout')
    for s,name in [(-1,'WingLeft'),(1,'WingRight')]:
        for offset,c in [(0,'4687a9'),(.016,'abe9eb'),(.033,'e7fbec')]:
            o=ball((s*.773,.37,.206+offset),(.734-offset*3,.241-offset*2,.036),c)
            o.rotation_euler.z=s*.45
        rod((.16*s,.1,.248),(1.29*s,.62,.25),.014,'68bcce',.004)
        group(name,(s*.125,.07,.20))
    save('Mosquito','mosquitoes')
    for electric in [True,False]:
        new()
        color=gold if electric else teal
        ring((0,0,0),.62,.067,ink)
        ring((0,-.032,0),.62,.06,color)
        ring((0,-.036,0),.552,.019,cream)
        for i in range(-6,7):
            a=i*.085;b=math.sqrt(.56**2-a*a)
            rod((a,0,-b),(a,0,b),.009,cream if electric else mint)
            rod((-b,0,a),(b,0,a),.009,cream if electric else mint)
        box((0,0,-.86),(.199,.124,.62),color,.05)
        box((0,0,-1.4),(.23,.18,.81),ink,.08)
        for i in range(7):box((0,0,-1.14-i*.095),(.24,.19,.039),plum,.017)
        box((0,0,-1.817),(.267,.21,.106),color,.045)
        if electric:
            box((0,-.067,-.83),(.112,.05,.18),ink,.02)
            box((0,-.097,-.79),(.078,.032,.08),red,.012)
            ball((0,-.076,-.989),(.025,.011,.025),mint)
        group('Frame')
        # Closed hand, a curled thumb and the sleeve, in the racket's local space.
        skin='e99466'
        ball((.13,0,-1.42),(.213,.204,.32),skin)
        for i in range(4):
            ball((-.017,-.119,-1.24-i*.139),(.21-i*.012,.106,.085),'ffb582')
        ball((.146,-.213,-1.33),(.105,.092,.205),'ffb582').rotation_euler.y=-.69
        sleeve()
        group('Grip')
        save('Racket' if electric else 'Swatter','props')
    new()
    for y in [-.15,.15]:
        ring((0,y,0),.91,.042,ink)
        ring((0,y-.023,0),.91,.021,cream)
    for i in range(20):
        a=i*pi/10
        x,z=.91*math.cos(a),.91*math.sin(a)
        rod((0,-.24,0),(x,-.15,z),.009,cream)
        rod((x,-.15,z),(x,.15,z),.012,plum)
    for r in [.37,.64]:
        ring((0,-.24+r*.09,0),r,.01,cream)
    ball((0,-.246,0),(.207,.07,.207),gold)
    ball((0,-.31,0),(.1,.02,.1),ink)
    box((0,.25,-.4),(.49,.24,1.2),cream)
    group('Guard')
    for i in range(3):
        a=i*2*pi/3
        ball((.478*math.sin(a),0,.478*math.cos(a)),(.231,.067,.382),teal).rotation_euler.y=a+.31
    group('Blades')
    save('Fan','props')
    new()
    wood='8e5151'
    box((0,0,.41),(2.72,4.04,.34),wood,.09)
    for x in [-1.21,1.21]:
        for y in [-1.84,1.84]:
            box((x,y,.25),(.216,.21,.5),plum)
        box((x,1.93,.765),(.21,.21,1.53),wood,.06)
        ball((x,1.93,1.54),(.141,)*3,gold)
    for z in [1.04,1.33]:
        box((0,1.93,z),(2.41,.142,.265),wood)
    box((0,0,.723),(2.65,3.89,.36),cream,.148)
    box((0,-.55,.941),(2.75,2.95,.159),teal,.077)
    for x in [-1.34,1.34]:
        box((x,-.55,.787),(.116,2.952,.42),teal,.055)
    box((0,.75,1.02),(2.76,.398,.117),mint,.052)
    for y in [-1.76,-1.59,.59]:
        box((0,y,1.022),(2.66,.052,.015),cream,.006)
    ball((-.17,1.356,.949),(1.046,.424,.195),'ffcd86').rotation_euler.z=.06
    group('Bunk')
    save('Bed','environments')


