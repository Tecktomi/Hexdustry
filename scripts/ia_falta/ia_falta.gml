function ia_falta(r, _veces = 1){
	with control{
		var _meta = _veces * r.meta, _dron = idd_arana
		if r.fabrica < 0
			_meta *= ia_personalidad.meta
		else if ia_personalidad.material != 1{
			if not ia_dron_posible(idd_arana)
				_dron = ia_dron_posible(idd_barco) ? idd_barco : idd_kamikaze
			if array_contains(dron_precio_id[_dron], r.rss)
				_meta *= ia_personalidad.material
		}
		return 1 - ia_ritmo[r.rss] / (_meta * (1 + ia_nivel * IA_NIVEL_META) * clamp(1.5 - jugador_recursos[JUGADOR_IA, r.rss] / (_meta * IA_RESERVA_MINUTOS), 0.25, 1.5))
	}
}
