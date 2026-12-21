function ia_plan_mejorar(_tiles_usados){
	with control{
		var _eval, _e, _version
		if ia_temporizador = 0{
			if jugador_recursos[JUGADOR_IA, idr_bronce] < 1
				return false
			ia_mejorar_camino = ia_elegir_linea(_tiles_usados)
		}
		if ++ia_temporizador > IA_TEMPORIZADOR{
			ia_temporizador = 0
			return false
		}
		_eval = ia_evaluar_linea(ia_mejorar_camino)
		if _eval[0] < 0 or _eval[1] < IA_SATURACION_MIN{
			ia_temporizador = 0
			return false
		}
		_e = edificio_id[# ia_mejorar_camino[_eval[0]], ia_mejorar_camino[_eval[0] + 1]]
		_version = ia_red_version
		construir(id_cinta_rapida, _e.dir, _e.a, _e.b, false, false, JUGADOR_IA)
		ia_red_version = _version
		return true
	}
}
