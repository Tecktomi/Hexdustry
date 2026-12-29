function ia_aplicar_ventaja(){
	with control{
		var p = ia_dificultad.ventaja ? ia_personalidad : null_personalidad, a = 0, b = 0, len = 0, _factor = 0
		var _edificios = array_create(edificio_max, array_create(0, 0)), _drones = array_create(dron_max, array_create(0, 0))
		for(a = 0; a < edificio_max; a++){
			_factor = (edificio_defensa[a] > 0) ? p.precio_torres : ((a = id_taladro) ? p.precio_taladro : 1)
			len = array_length(edificio_precio_num[a])
			_edificios[a] = array_create(len, 0)
			for(b = 0; b < len; b++)
				array_set(_edificios[a], b, max(1, round(edificio_precio_num[a, b] * _factor)))
		}
		for(a = 0; a < dron_max; a++){
			len = array_length(dron_precio_num[a])
			_drones[a] = array_create(len, 0)
			for(b = 0; b < len; b++)
				array_set(_drones[a], b, max(1, round(dron_precio_num[a, b] * p.precio_drones)))
		}
		equipo_precio_num[JUGADOR_IA] = _edificios
		equipo_dron_precio_num[JUGADOR_IA] = _drones
		equipo_tecnologia_precio[JUGADOR_IA] = p.precio_tecnologia
	}
}
