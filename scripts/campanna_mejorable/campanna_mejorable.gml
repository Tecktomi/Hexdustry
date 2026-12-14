function campanna_mejorable(territorio){
	with control
		return world_visible[territorio] = 2 and world_mejora[territorio] < CAMPANNA_MEJORA_MAX and campanna_en_curso = -1 and campanna_defensa = -1 and campanna_mensaje = CAMPANNA_MENSAJE_NINGUNO and campanna_alcanza(world_produccion_id[territorio], campanna_mejora_costo(territorio))
}
