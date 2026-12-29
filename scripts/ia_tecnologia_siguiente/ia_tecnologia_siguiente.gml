function ia_tecnologia_siguiente(index){
	with control{
		var i = 0, p = 0
		var len = 0
		if index = id_tunel_salida
			index = id_tunel
		len = array_length(tecnologia_prev[index])
		for(i = 0; i < len; i++){
			p = tecnologia_prev[index, i]
			if not edificio_tecnologia[JUGADOR_IA, p]
				return ia_tecnologia_siguiente(p)
		}
		return index
	}
}
