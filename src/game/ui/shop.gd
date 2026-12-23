extends Control

var game: Node3D
var hover := -1

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func item_at(p: Vector2) -> int:
	for i in 3:
		if Rect2(173+i*322,165,294,369).has_point(p):
			return i
	if Rect2(173,556,386,63).has_point(p):
		return 3
	if Rect2(883,556,236,63).has_point(p):
		return 4
	return -1

func handle(event: InputEvent) -> void:
	var choice := -1
	if event is InputEventMouseMotion:
		hover = item_at(event.position)
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		choice = item_at(event.position)
	elif event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1, KEY_2, KEY_3: choice = event.keycode-KEY_1
			KEY_U: choice = 3
			KEY_ENTER, KEY_KP_ENTER: choice = 4
	if choice == 4:
		hover = -1
		game.night += 1
		game.start_night()
		game.pause_play(false)
	elif choice == 3:
		if game.stars > 0 and game.upgrade < 2:
			game.stars -= 1
			game.upgrade += 1
	elif choice >= 0:
		game.buy_or_equip(choice)
	queue_redraw()

const PEN := Color("273251")
const PAPER := Color("fff4d6")
const GOLD := Color("ffbd45")
const GREEN := Color("60d8b7")
const RED := Color("d35a42")

func box(x:int,y:int,w:int,h:int,c:Color,r:=14)->void:
	var b := StyleBoxFlat.new()
	b.bg_color=c
	b.set_corner_radius_all(r)
	draw_style_box(b,Rect2(x,y,w,h))

func words(x:int,y:int,s:String,n:int,c:=PEN,w:=0)->void:
	draw_string(ThemeDB.fallback_font,Vector2(x,y),s,HORIZONTAL_ALIGNMENT_CENTER if w else HORIZONTAL_ALIGNMENT_LEFT,w if w else -1,n,c)

func star(x:int,y:int)->void:
	var pts := PackedVector2Array()
	for i in 10:
		pts.append(Vector2(x,y)+Vector2.UP.rotated(i*PI/5)*(17 if i%2==0 else 8.5))
	draw_colored_polygon(pts,GOLD)

func weapon(x:int,electric:bool)->void:
	draw_set_transform(Vector2(x,301),0.52)
	var color := GOLD if electric else GREEN
	for width in [23,15]:
		draw_line(Vector2(0,8),Vector2(0,85),PEN if width==23 else color,width,true)
	draw_line(Vector2(0,56),Vector2(0,88),PEN,22,true)
	for y in [61,70,79]:
		draw_line(Vector2(-7,y),Vector2(7,y),color,3,true)
	draw_circle(Vector2(0,-31),56,PEN,true,-1,true)
	draw_circle(Vector2(0,-31),51,color,true,-1,true)
	draw_circle(Vector2(0,-31),42,PEN,true,-1,true)
	for i in range(-3,4):
		var h:=sqrt(41*41-i*i*100)
		draw_line(Vector2(i*10,-31-h),Vector2(i*10,-31+h),PAPER,1.6,true)
		draw_line(Vector2(-h,-31+i*10),Vector2(h,-31+i*10),PAPER,1.6,true)
	if electric:
		draw_colored_polygon(PackedVector2Array([Vector2(-65,-32),Vector2(-97,5),Vector2(-72,1),Vector2(-87,42),Vector2(-45,-10),Vector2(-68,-4)]),GOLD)
		draw_circle(Vector2(0,38),5,RED)
	draw_set_transform(Vector2.ZERO)

func hand(x:int)->void:
	draw_set_transform(Vector2(x,312),-0.32)
	for border in [true,false]:
		var col:=PEN if border else Color("f8a572")
		var r:=5 if border else 0
		for i in 4:
			var pos:=Vector2(-31+i*21,[-53,-70,-62,-43][i])
			draw_line(pos,Vector2(pos.x,9),col,20+r*2,true)
			draw_circle(pos,10+r,col,true,-1,true)
		draw_circle(Vector2(0,12),43+r,col,true,-1,true)
		draw_line(Vector2(-24,26),Vector2(-61,-7),col,23+r*2,true)
		draw_circle(Vector2(-61,-7),11+r,col,true,-1,true)
	box(-35,44,70,27,PEN,7)
	box(-30,49,60,17,RED,5)
	draw_set_transform(Vector2.ZERO)

func _draw()->void:
	draw_rect(Rect2(0,0,1280,720),Color("192443"))
	box(70,37,1140,658,Color("0d1630"),26)
	box(63,25,1140,658,Color("ef8059"),26)
	box(79,37,1109,631,PAPER,20)
	for y in range(85,654,31):
		draw_line(Vector2(80,y),Vector2(1187,y),Color("d7dcca"),1)
	draw_line(Vector2(144,38),Vector2(144,667),Color("edab96"),2)
	for y in range(74,655,47):
		draw_circle(Vector2(102,y),10,PEN)
		box(49,y-5,57,10,Color("a4b6cf"),5)
	words(176,85,"MORNING %02d    /    "%game.night + ("SWEET DREAMS   +1 STAR" if game.won else ("GROUNDED   +0 STARS" if game.grounded else "FOOLED THEM   +0 STARS")),17,RED)
	words(174,140,"My mosquito kit",44)
	box(886,72,226,57,PEN)
	star(921,100)
	words(950,109,str(game.stars)+(" star saved" if game.stars==1 else " stars saved"),22,PAPER)
	for i in 3:
		var x:=173+322*i
		box(x+4,184,294,357,Color("c8c3ad"))
		box(x,177,294,357,PEN if hover==i or i==game.weapon else Color("bcbba9"))
		box(x+4,181,286,349,Color("fffdee") if i!=game.weapon else Color("d3f5e6"))
		box(x+91,165,112,28,[Color("bdd6e6"),GREEN,Color("f7cf83")][i],2)
		words(x,186,"0"+str(i+1),16,PEN,294)
		if i==0: hand(x+147)
		else: weapon(x+147,i==2)
		words(x,417,game.NAMES[i],25,PEN,294)
		words(x,450,["Clap   /   40%   /   Silent","Sweep   /   65%   /   Quiet","Hold   /   95%   /   Loud"][i],17,PEN,294)
		var action := "Equip"
		var available := true
		if i == game.weapon:
			action = "Equipped"
			available = false
		elif i > game.owned:
			var cost: int = game.PRICES[i]
			action = "Buy for %d star%s" % [cost,"s" if cost>1 else ""]
			if i > game.owned+1:
				action = "Swatter first  /  2 stars"
				available = false
			elif cost > game.stars:
				action = "Need %d more" % (cost-game.stars)
				available = false
		if available:
			box(x+25,468,244,47,GREEN if hover==i else PEN)
		words(x,499,action,18,PAPER if available and hover!=i else PEN,294)
	box(173,556,386,63,GREEN if hover==3 else Color("c6e8db"))
	var status := "Max" if game.upgrade==2 else "+1 for 1 star"
	words(173,594,"[U]  Tolerance %d/2    /    %s"%[game.upgrade,status],18,PEN,386)
	words(580,595,"Caught awake   %d"%game.caught,18)
	box(883,556,236,63,GREEN if hover==4 else GOLD)
	words(883,594,"Next night   [Enter]",20,PEN,236)
	words(173,650,"Click a card or press 1, 2, 3 to buy or equip.     Q switches owned weapons at night.",16)
