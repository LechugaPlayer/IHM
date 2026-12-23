extends Control

var game: Node3D
const INK := Color("15203a")
const CREAM := Color("fff1d2")
const MINT := Color("83efcb")
const GOLD := Color("ffcf78")
const RED := Color("ff8978")

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	size = Vector2(1280,720)

func label_at(x: float,y: float,line: String,sz := 18,color := CREAM) -> void:
	draw_string(ThemeDB.fallback_font,Vector2(x,y),line,HORIZONTAL_ALIGNMENT_LEFT,-1,sz,color)

func center(y: float,line: String,sz := 20,color := CREAM) -> void:
	draw_string(ThemeDB.fallback_font,Vector2(0,y),line,HORIZONTAL_ALIGNMENT_CENTER,1280,sz,color)

func _draw() -> void:
	var g = game
	if g.done:
		return
	draw_rect(Rect2(0,0,1280,68),INK)
	label_at(26,28,"SUMMER   /   NIGHT %02d" % g.night,16,GOLD)
	label_at(26,53,"%02d:%02d  until bed check" % [int(ceil(g.remaining))/60,int(ceil(g.remaining))%60],18)
	var nearby: int = g.nearby_buzzers()
	label_at(344,28,"%d in room" % g.bugs.size(),20)
	label_at(344,53,"%d nearby   /   tolerate %d" % [nearby,g.tolerance()],16,MINT if nearby<=g.tolerance() else GOLD)
	label_at(615,28,"FAN   "+("ON" if g.fan_on else "OFF"),16,MINT)
	label_at(615,53,g.NAMES[g.weapon]+["   /   clap","   /   sweep","   /   hold"][g.weapon],17)
	label_at(940,28,"PARENTS   /   NOISE",16,RED if g.warning>0 else GOLD)
	draw_rect(Rect2(940,41,292,8),Color("394467"))
	draw_rect(Rect2(940,41,2.92*g.noise,8),RED if g.noise>65 else MINT)
	if g.practice:
		draw_rect(Rect2(0,0,1280,68),INK)
		label_at(28,42,"PRACTICE    /    One mosquito",21,GOLD)
		center(42,g.NAMES[g.weapon],19,MINT)
		label_at(1010,42,"P    Return to night",18)
	if g.waiting:
		draw_rect(Rect2(0,0,1280,68),INK)
		center(45,"I HATE MOSQUITOES     /     Summer nights",29,GOLD)
		draw_rect(Rect2(0,606,1280,114),INK)
		center(638,"Sleep for 10 seconds. Only mosquitoes buzzing close to your head can wake you.",19)
		center(668,"Noise brings your parents early. Be in bed for the final check or get grounded.",18,MINT)
		center(700,"ENTER     Start night one             P     Practice with one mosquito",21,GOLD)
		return
	if g.paused:
		draw_rect(Rect2(0,0,1280,720),Color(0.04,0.06,0.16,0.76))
		center(360,"Paused   /   Esc to resume",28)
		return
	if not g.sleeping:
		if g.weapon != 0 and g.swing < 0.38 and g.swing > 0.255:
			var tip: Vector2 = g.room.camera.unproject_position(g.room.arm.global_position)
			var ink := GOLD if g.weapon==2 else CREAM
			for i in 3:
				var tail := tip + Vector2(44,30*(i-1))
				var length := minf(1070-tail.x,180-i*37)
				draw_line(tail,tail+Vector2(length,-0.14*length),Color(ink,0.52),5-i,true)
		var cross := size*0.5
		var tint := CREAM
		if is_instance_valid(g.target):
			tint = MINT if g.in_reach(g.target) else RED
			draw_rect(Rect2(594,303,92,26),INK)
			center(322,["CLAP","SWING","ZAP"][g.weapon] if g.in_reach(g.target) else "CLOSER",16,tint)
		draw_arc(cross,10,0,TAU,32,INK,5,true)
		draw_arc(cross,10,0,TAU,32,tint,3,true)
		draw_circle(cross,2,tint)
		if g.burst > 0:
			var at: Vector2 = g.contact_point
			var t: float = 1-g.burst/0.16
			for i in 9:
				var ray := Vector2.RIGHT.rotated(i*TAU/9)
				draw_line(at+ray*(10+34*t),at+ray*(19+48*t+8*(i%2)),GOLD if g.survived else MINT,4*(1-t)+1,true)
		if g.near_bed() and not g.practice:
			draw_rect(Rect2(572,540,136,34),INK)
			center(564,"E   Sleep",18,MINT)
	if g.final_check():
		draw_rect(Rect2(305,79,670,42),INK)
		center(107,("Final check!   Stay in bed   %.1f" if g.sleeping else "Final check!   Get in bed or you're grounded   %.1f") % g.remaining,19,RED)
	elif g.warning>0:
		draw_rect(Rect2(350,79,580,42),INK)
		center(107,"Footsteps!   Get into bed before the door opens   %.1f" % g.warning,19,RED)
	draw_rect(Rect2(0,606,1280,114),INK)
	if g.practice:
		center(638,g.message if g.notice>0 else "Listen for a flyby. Check the walls when the buzzing stops.",20,MINT)
		center(671,"WASD    Move       /       Click    Attack       /       Q    Change weapon       /       Space    Jump",17)
		center(700,"M    Sound       /       H    Camera shake       /       Esc    Pause",16,GOLD)
		return
	if g.sleeping:
		center(638,"Z z z    %.1f / %.0f s       E   Get up" % [g.slept,g.sleep_seconds],22,MINT)
	elif g.notice>0:
		center(638,g.message,22,GOLD)
	else:
		center(638,"Get to bed for 10 quiet seconds" if g.near_bed() or g.bugs.size()<=g.tolerance() else "Aim at a mosquito and move closer until the crosshair turns green",20,MINT)
	center(672,"WASD   Move      /      Shift   Crawl      /      Space   Jump      /      C   Climb bed      /      E   Sleep      /      Click   Attack    /    Esc   Pause",17)
	center(700,"Q   Change weapon      /      F   Fan (+1 tolerance)      /      M   "+("Unmute" if g.muted else "Mute")+"      /      Fill the noise bar and your parents will check",16,GOLD)
