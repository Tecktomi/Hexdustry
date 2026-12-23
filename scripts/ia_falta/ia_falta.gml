function ia_falta(r){
	with control
		return 1 - ia_ritmo[r.rss] / (r.meta * (1 + ia_nivel * IA_NIVEL_META) * clamp(1.5 - jugador_recursos[JUGADOR_IA, r.rss] / (r.meta * IA_RESERVA_MINUTOS), 0.25, 1.5))
}
