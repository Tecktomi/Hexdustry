function ia_taladro_util(q, _rss){
	with control
		return check_colision(q[2], q[3], id_taladro, q[1]) and ia_taladro_reserva(q[2], q[3], q[1], array_get_index(ore_recurso, _rss)) >= IA_TALADRO_MINIMO
}
