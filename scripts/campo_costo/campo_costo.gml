function campo_costo(_campo, a, b){
	with control{
		var _terrenos_validos = _campo.agua ? tag_agua : terreno_caminable, _edificio = null_edificio
		if not _terrenos_validos[terreno[# a, b]]
			return infinity
		if edificio_bool[# a, b]{
			_edificio = edificio_id[# a, b]
			if tag_edificio_solido[_edificio.index]
				return aliados[# _campo.equipo, _edificio.jugador] ? edificio_costo_paso[_edificio.index] : infinity
		}
		return 1
	}
}