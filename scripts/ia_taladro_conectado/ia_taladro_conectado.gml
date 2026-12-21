function ia_taladro_conectado(a, b, rss){
	with control{
		if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
			return false
		var t = edificio_id[# a, b], i, o
		if t.jugador != JUGADOR_IA or t.index != id_taladro
			return false
		for(i = array_length(t.outputs) - 1; i >= 0; i--){
			o = t.outputs[i]
			if o.jugador != JUGADOR_IA
				continue
			if o.index = id_nucleo
				return true
			if (tag_edificio_cinta[o.index] or o.index = id_enrutador) and ia_grid_camino[# o.a, o.b] & (1 << rss) and o.carga_total < edificio_carga_max[o.index] and array_length(ia_seguir_linea(o.a, o.b, IA_ENRUTADORES_MAX)) > 0
				return true
		}
		return false
	}
}
