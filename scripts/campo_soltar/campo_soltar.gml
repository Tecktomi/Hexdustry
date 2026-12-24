function campo_soltar(_campo){
	with control{
		if not is_struct(_campo)
			exit
		if --_campo.usos <= 0 and (_campo.equipo != JUGADOR_IA or _campo.a != spawn_x or _campo.b != spawn_y)
			campo_destruir(_campo)
	}
}