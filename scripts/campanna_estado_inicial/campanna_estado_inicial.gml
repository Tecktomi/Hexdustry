function campanna_estado_inicial(){
	with control{
		var a = 0, b = array_get_index(world_tutorial, 1)
		world_visible = array_create(array_length(world_visible), 0)
		world_visible[b] = 1
		world_enemigo = array_create(array_length(world_enemigo), false)
		world_enemigo[CAMPANNA_CAPITAL_ENEMIGA] = true
		world_mejora = array_create(array_length(world_mejora), 0)
		campanna_seleccion = -1
		world_nivel = 1
		campanna_turno = 0
		campanna_en_curso = -1
		campanna_defensa = -1
		campanna_defensa_iniciada = false
		campanna_mensaje = CAMPANNA_MENSAJE_NINGUNO
		campanna_tip = -1
		campanna_recursos = array_create(rss_max, 0)
		campanna_tecnologia = array_create(edificio_max, false)
		for(a = array_length(tecnologia_nivel_edificios[0]) - 1; a >= 0; a--)
			campanna_tecnologia[tecnologia_nivel_edificios[0, a]] = true
		for(a = array_length(world_requisitos[b]) - 1; a >= 0; a--)
			campanna_tecnologia[world_requisitos[b, a]] = true
	}
}
