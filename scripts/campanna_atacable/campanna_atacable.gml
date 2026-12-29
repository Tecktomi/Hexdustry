function campanna_atacable(territorio){
	with control{
		var a = 0
		if campanna_en_curso != -1 or campanna_defensa != -1 or campanna_mensaje != CAMPANNA_MENSAJE_NINGUNO or world_visible[territorio] != 1 or not campanna_alcanza(world_costo_id[territorio], world_costo_num[territorio], campanna_costo_multiplicador(territorio))
			return false
		for(a = array_length(world_requisitos[territorio]) - 1; a >= 0; a--)
			if not campanna_tecnologia[world_requisitos[territorio, a]]
				return false
	}
	return true
}