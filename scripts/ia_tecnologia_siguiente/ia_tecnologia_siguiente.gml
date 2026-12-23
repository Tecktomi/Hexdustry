function ia_tecnologia_siguiente(index){
	with control{
		var i, p
		if index = id_tunel_salida
			index = id_tunel
		for(i = 0; i < array_length(tecnologia_prev[index]); i++){
			p = tecnologia_prev[index, i]
			if not edificio_tecnologia[JUGADOR_IA, p]
				return ia_tecnologia_siguiente(p)
		}
		return index
	}
}
