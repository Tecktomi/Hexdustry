function ia_tecnologia_siguiente(index){
	with control{
		var i, p
		if index = id_tunel_salida
			index = id_tunel
		var len_tecnologia_prev = array_length(tecnologia_prev[index])
		for(i = 0; i < len_tecnologia_prev; i++){
			p = tecnologia_prev[index, i]
			if not edificio_tecnologia[JUGADOR_IA, p]
				return ia_tecnologia_siguiente(p)
		}
		return index
	}
}
