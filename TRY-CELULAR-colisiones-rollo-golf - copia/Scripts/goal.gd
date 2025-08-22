extends Area2D


func _on_body_entered(body: Node2D) -> void:#en este caso body es el Goal(META)
	print("VICTORY")
	#print(body.name) #wow, esto es solo para comprobar si funciona y si, lo que hace es que al tocar este goal
	#en la console nos imprime el nombre de la bola(palyer) cada vez que toca la meta(goal)
	#me quede en part 2 min 6:55
