function campanna_investigable(index){
	with control{
		var a = 0
		if campanna_en_curso != -1 or campanna_defensa != -1 or campanna_mensaje = CAMPANNA_MENSAJE_DERROTA or campanna_tecnologia[index] or tecnologia_mision[index] >= world_nivel
			return false
		for(a = array_length(tecnologia_prev[index]) - 1; a >= 0; a--)
			if not campanna_tecnologia[tecnologia_prev[index, a]]
				return false
	}
	return true
}