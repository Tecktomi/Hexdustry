function ia_falta_toma(_rss){
	with control
		if ia_queue[0][0] = ia_queue_mejorar and ia_queue[0][1] != IA_MEJORAR_SILO and not is_undefined(ia_receta(_rss))
			ia_sin_toma[ia_queue[0][1] = IA_MEJORAR_EJERCITO] = _rss
}