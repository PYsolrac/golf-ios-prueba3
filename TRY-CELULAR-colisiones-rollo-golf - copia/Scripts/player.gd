extends RigidBody2D

var first_touch
var release
#var debug = true #creo que es para asegurar el hecho de que se detecte el player al tocar el goal
#wow, creo que entiendo, esta variable lo que hace es encontrar y corregir algun error, en este caso 
#creo que la usamos para ver si se imprime victory al tocar el goal y para no tardar tantos intentos
#usamos lo llamado gamedev para "hacer trampa" y en vez de tener un limite de rebotes, son infinitos
#mientras esto este activo

@export var bounce_limit = 7 #esto es de la parte 2 del video
#WOW YA ENTIENDO PARA QUE SIRVE EL @EXPORT ES PARA MANDAR ESTA VARIABLE QUE CREAMOS EN ESTE CASO EN EL NODE DE 
#PLAYER AHORA EN LA VENTANA DERECHA EN INSPECTOR NOS APARECE ESTA VARIABLE Y LA PODEMOS MODIFICAR :)

var number_of_bounces = 0

func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("Click")): #Me sale Click ya que antes habia agregado un input map 
		#precisamente que le puse de nombre Click y se refiere al clic izquierdo del mouse, no se que es lo de
		#device 0
		first_touch = get_global_mouse_position()
		
	if(Input.is_action_just_released("Click")):
		release = get_global_mouse_position()
		var direction = -(release - first_touch).normalized() #El normalized simplifica la fisica de la bola
		linear_velocity = direction * delta * 30000 #el 30000 no me quedo claro porque pero esta relacionado con
		#el framerate y delta
		
		#Casi acabo el video me quede en min 8:50 CURIOSO, DESCUBRI QUE HASTA AQUI AL MOMENTO DE DISPARAR LA BOLA
		#SI LE DAS UN CLIC EN CUALQUIER LUGAR DE LA PANTALLA, LA PELOTA SE QUEDA PARADA Y ESO NO DEBERIA PASAR
		#PERO SI EL MAN LO ARREGLA, PODRIA HACER QUE SEA COMO UN PODER QUE PARE LA BOLA PARA FACILITAR todo
		
		#TAMBIEN CURIOSO, CON LAS ACTUALIZACIONES DE GODOT, AHORITA EN MIN 11:00 HACE ALGO PARA QUE LA BOLA
		#VAYA SIEMPRE A LA MISMA VELOCIDAD, PERO A MI NO ME FUNCIONA ESO, EN MI CASO LA BOLA VA DISMINUYENDO
		#DE VELOCIDAD LO CUAL EN ESTE EJEMPLO QUE EL PUSO NO NOS INTERESA, PERO PARA EL JUEGO QUE YO DIGO
		#EN VERDAD SI, YA QUE EN EL GOLF LA PELOTA DISMINUYE SU VELOCIDAD CON EL TIEMPO
		
		#ESTO DE ABAJO SE SUPONE QUE ES UNA SOLUCION PARA QUE LA BOLA MANTENGA SU VELOCIDAD, CHECAR BIEN MAÑANA
		#var ball_speed = Vector2(600,600)
		#func _physics_process(delta: float) -> void:
		#	var collision_info = move_and_collide(ball_speed * delta)
		#	if collision_info:
		#		ball_speed = ball_speed.bounce(collision_info.get_normal())
		#WOW, REVISE LOS COMENTARIOS Y LO UNICO QUE HABIA QUE HACER ERA EN LA PESTAÑA DE INSPECTOR CAMBIAR EN 
		#LINEAR EL DAMP MODE DE COMBINE CAMBIARLO A REPLACE Y YA MANTIENE LA VELOCIDAD LA BOLA :)
		
		#ME ESTA GUSTANDO MUCHO :) ES MUY PARECIDO POR NO DECIR IGUAL A LO QUE ESTABA BUSCANDO Y ADEMAS
		#PARECE SER MUY FACIL DE HACER LITERALMENTE TENGO YA LA MECANICA DEL JUEGO Y SOLO SE EDITO EL TEMA
		#DE QUE DETECTE A DONDE TIRAS LA PELOTA YA QUE LAS FISICAS DEL REBOTE YA ESTABAN. VOY A VER PART 2
		
func _on_body_entered(body: Node) -> void: #esta señal o funcion detecta nos ayudara a detectar los rebotes en
	#un cuerpo
	#VALE, POR LO QUE VEO LAS FUNCIONES FUNCIONAN TAL CUAL LA DESCRIPCION, EN ESTE CASO todo EL CODIGO QUE VOY
	#A PONER JUSTO EN ESTA FUNCION ACTUARA EN EL MOMENTO EN EL QUE LA PELOTA TOQUE ALGO
	number_of_bounces += 1
#JODER MUY INTERESANTE EL PLANTEAMIENTO AQUI, EN VEZ DE USAR LA VARIABLE DE BOUNCE LIMIT QUE CREAMOS ANTES 
#Y SOLO AQUI RESTARLE 1 CADA VEZ QUE LA PELOTA REBOTE YA QUE ASI SABEMOS CUANDO LLEGA A 4 QUE ES LO QUE 
#INDICAMOS COMO MAXIMO NUMERO DE TOQUES, MEJOR CREAMOS UNA VARIABLE QUE SEGUIRA EL NUMERO DE REBOTES DE MODO
#QUE INDEPENDIENTEMENTE DE DONDE ESTE O APAREZCA LA PELOTA LOS CONTARA, SIN TENER QUE TENER EN CUENTA 
#CUANDO EL JUEGO SE RESETEA O ALGO ASI, SIMPRE SABREMOS DE ESTE MODO QUE EMPEZAMOS A CONTAR LOS REBOTES EN 0
	$GPUParticles2D.emitting = true

	if(number_of_bounces > bounce_limit): #and debug == false):
		#INTERESANTE ESTO TAMBIEN, PRIMERO EL MAN HIBA A PONER ESTA FUNCION DENTRO DE LA FUNCION PRINCIPAL DE
		#PROCESS PERO DECIDIO PONERLA AFUERA YA QUE AL PARECER SI LA PONE DENTRO DE PROCESS VA A HACER QUE 
		#ESTA FUNCION SE ESTE CHECANDO CADA VEZ, Y NO ES NECESARIO HACER ESO, LO QUE ME HACE PENSAR QUE LO 
		#QUE SE PONGA EN PROCESS ES COMO LO MAS IMPORTANTE, LO QUE SE DEBE CHECAR SIEMPRE VARIAS VECES CADA VEZ
		#Y NOSOTROS SOLO LO DEBEMOS CHECAR 1 VEZ YA QUE SABEMOS QUE EL NUMBER OF BOUNCES AUMENTO, POR LO QUE 
		#SOLO DEBEMOS CHECAR ESTO CUANDO SEA EL SIGUIENTE REBOTE Y QUE SEA O NO MAYOR AL NUMERO DE LIMITE DE 
		#REBOTE(BOUNCE LIMIT) QUE INDICAMOS QUE ES 4
		get_parent().remove_child(self)
		queue_free()
		#esto hara que el jugador muera, hara que la bola desaparezca despues de rebotar 4 veces, lo cambiamos 
		#a 7 ahora de momento, Y la bola desaparece despues del ultimo rebote 
#AHORA VAMOS A AGREGAR EL GOAL, OSEA LA META O HOYO DONDE DEBE LLEGAR LA BOLA, PARA AHORRAR TIEMPO VAMOS A 
#USAR LA MISMA PELOTA QUE CREE PERO DE OTRO COLOR, LO IDEAL SERIA HACER UN AGUJERO DE HOYO EN 1 O ALGO ASI

#QUE SAD, OTRA VEZ DEJO LOS TUTORIALES AQUI EL MAN :( ACABO CON LO DE LAS PARTICULAS

#WOW JEJE GOD, DESPUES DE QUE ACABO EL VID HICE MI PROPIO GOAL RAPIDO EN LIBRESPRITE Y ME QUEDO MUY BIEN
#HICE UN HOYO EN 1 Y PARA EVITAR MOVERLE AL CODIGO DEL GOAL HICE OTRO CON MI NUEVA IMG Y OCULTE EL ANTIGUO
