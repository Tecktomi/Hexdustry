function ia_falta(r, _veces = 1){
	with control{
		var _meta = _veces * r.meta * (r.fabrica < 0 ? ia_personalidad.meta : (array_contains(dron_precio_id[ia_dron], r.rss) ? ia_personalidad.material : 1))
		return 1 - ia_ritmo[r.rss] / (_meta * (1 + ia_nivel * IA_NIVEL_META) * clamp(1.5 - jugador_recursos[JUGADOR_IA, r.rss] / (_meta * IA_RESERVA_MINUTOS), 0.25, 1.5))
	}
}
