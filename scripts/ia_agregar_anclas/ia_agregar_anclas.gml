function ia_agregar_anclas(_anclas, a, b, _obra, _tiles_usados){
	with control{
		var _size = 0, _x = 0, _y = 0, i = 0, m = 0, v = 0, len = 0, p = null_plantilla
		if _tiles_usados[# a, b] or ia_bloqueo[# a, b] != 0
			exit
		p = _obra.plantillas[0]
		_size = edificio_size[p.piezas[0][0]]
		_x = pre_abtox[# a + 1, b + 1]
		_y = pre_abtoy[# a + 1, b + 1]
		v = is_undefined(_obra.destino) ? ia_grid_real[# a, b] : ia_distancia_celdas(a, b, _obra.destino[0], _obra.destino[1])
		if p.liquido >= 0
			v += IA_AGUA_PESO * ds_grid_get(ia_grid_liquido(p.liquido, not p.evaporar), a, b)
		if is_infinity(v)
			exit
		len = array_length(_obra.xy)
		for(i = 0; i < len; i += 2)
			v += point_distance(_obra.xy[i], _obra.xy[i + 1], _x, _y) / TILE_HEIGHT
		for(m = 0; m < 2; m++)
			if ia_solido_libre(a, b, m, _size, _tiles_usados)
				array_push(_anclas, [v, a, b, m])
	}
}
