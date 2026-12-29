function aplicar_tecnologia_campanna(){
	with control{
		var a = 0, b = 0
		tecnologia = true
		for(a = 0; a < edificio_max; a++){
			mision_edificios[a] = campanna_tecnologia[a] or not tag_edificio_construible[a]
			for(b = 0; b < EQUIPOS; b++){
				array_set(edificio_tecnologia[b], a, campanna_tecnologia[a])
				array_set(edificio_tecnologia_desbloqueable[b], a, false)
			}
		}
		categorias_disponibles()
	}
}