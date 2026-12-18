function campo_costo(_campo, _a, _b){
	with control{
		var _terrenos_validos = _campo.agua ? tag_agua : terreno_caminable, _edificio
		if not _terrenos_validos[terreno[# _a, _b]]
			return infinity
		if edificio_bool[# _a, _b]{
			_edificio = edificio_id[# _a, _b]
			if tag_edificio_solido[_edificio.index]
				return aliados[# _campo.equipo, _edificio.jugador] ? edificio_costo_paso[_edificio.index] : infinity
		}
		return 1
	}
}