function puntaje_rivales(){
	with control{
		var a = 0, _rivales = array_create(0, 0)
		for(a = 1; a < EQUIPO_LIMIT; a++)
			if a != jugador and aliados[# a, jugador] and ((a = JUGADOR_IA) ? game_mode = GAMEMODE_IA : pvp_rivales)
				array_push(_rivales, a)
		return _rivales
	}
}
