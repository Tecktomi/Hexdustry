function ia_buscar_desvio(edificio, _lateral, _salida, rss){
	with control{
		var dir = edificio.dir, _giro = (_lateral - dir + 6) mod 6, _lado, _pos, e, i, _junto, _libre, _marca = ia_grid_camino[# edificio.a, edificio.b]
		if _giro != 1 and _giro != 5
			return undefined
		_lado = (_giro = 1) ? 1 : -1
		_pos = next_to(edificio.a, edificio.b, dir)
		if _pos[0] < 0 or _pos[1] < 0 or _pos[0] >= xsize or _pos[1] >= ysize or not edificio_bool[# _pos[0], _pos[1]]
			return undefined
		e = edificio_id[# _pos[0], _pos[1]]
		if e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index] or e.dir = (dir + 2 * _lado + 6) mod 6 or e.dir = (dir + 3) mod 6
			return undefined
		_libre = ia_desvio_posible(edificio.a, edificio.b, dir, _lado, _salida)
		if is_undefined(_libre)
			return undefined
		_pos = next_to(edificio.a, edificio.b, _lateral)
		_junto = ia_junto_emisor[# _pos[0], _pos[1]]
		for(i = 0; i < array_length(rss); i++)
			if _marca & (1 << rss[i]) and (_junto = 0 or _junto = rss[i] + 1)
				return {rss : rss[i], libre : _libre, opuesto : next_to(edificio.a, edificio.b, dir - _lado)}
		return undefined
	}
}
