function ia_find_rss(_ore, _tiles_usados, _al_nucleo = true){
	with control{
		var _lista = ia_ores[_ore], len = array_length(_lista), a, b, dir, dis, temp_list, i, j, k, aa, bb, sa, sb, _rss = ore_recurso[_ore], _vecinos, _apto, _reserva, _valor, _mejor = infinity, _espera = false, _res = {a : 0, b : 0, dir : 0, flag : false, dis : 0, ta : 0, tb : 0, conectado : false}
		if ia_fallos_version != ia_red_version{
			ia_fallos_version = ia_red_version
			ia_fallos = []
		}
		for(i = 0; i < len; i++){
			a = _lista[i][0]
			b = _lista[i][1]
			if ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA and jugador_recursos[JUGADOR_IA, idr_hierro] < IA_PUENTE_HIERRO{
				_espera = true
				continue
			}
			if ia_grid_real[# a, b] - IA_TALADRO_PESO * IA_TALADRO_RESERVA >= _mejor or (_al_nucleo and ia_fallo_ruta(a, b, _rss))
				continue
			for(dir = 0; dir < 2; dir++){
				_reserva = ia_taladro_reserva(a, b, dir, _ore)
				_valor = ia_grid_real[# a, b] - IA_TALADRO_PESO * _reserva
				if _reserva <= 0 or _valor >= _mejor or not check_colision(a, b, id_taladro, dir) or not ia_permitido(id_taladro, dir, a, b)
					continue
				temp_list = get_size(a, b, dir, edificio_size[id_taladro])
				_apto = true
				for(k = 0; k < array_length(temp_list) and _apto; k += 2)
					if _tiles_usados[# temp_list[k], temp_list[k + 1]]
						_apto = false
				if not _apto
					continue
				_vecinos = ia_vecinos_receptores(temp_list, _rss)
				if _vecinos < 0
					continue
				dis = infinity
				aa = -1
				bb = -1
				temp_list = get_arround(a, b, dir, edificio_size[id_taladro])
				for(k = 0; k < array_length(temp_list); k += 2){
					sa = temp_list[k]
					sb = temp_list[k + 1]
					if sa < 0 or sb < 0 or sa >= xsize or sb >= ysize or _tiles_usados[# sa, sb] or ia_grid_real[# sa, sb] >= dis
						continue
					if (_al_nucleo and check_tile_usado(sa, sb, ia_tiles_nucleo)) or (not edificio_bool[# sa, sb] and terreno_cinta[terreno[# sa, sb]] and (ia_junto_emisor[# sa, sb] = 0 or ia_junto_emisor[# sa, sb] = _rss + 1)){
						dis = ia_grid_real[# sa, sb]
						aa = sa
						bb = sb
					}
				}
				if aa < 0 and _al_nucleo and _vecinos = 1{
					dis = 0
					aa = a
					bb = b
				}
				if aa < 0
					continue
				_mejor = _valor
				_res = {a : aa, b : bb, dir : dir, flag : true, dis : dis, ta : a, tb : b, conectado : (_vecinos = 1)}
			}
		}
		_res.espera = _espera
		if not _res.flag
			return _res
		array_push(ia_build_queue, [id_taladro, _res.dir, _res.ta, _res.tb])
		temp_list = get_size(_res.ta, _res.tb, _res.dir, edificio_size[id_taladro])
		for(i = 0; i < array_length(temp_list);){
			sa = temp_list[i++]
			sb = temp_list[i++]
			for(j = array_length(_lista) - 1; j >= 0; j--)
				if sa = _lista[j][0] and sb = _lista[j][1]{
					array_delete(_lista, j, 1)
					array_push(_lista, [sa, sb])
					break
				}
			_tiles_usados[# sa, sb] = true
		}
		return _res
	}
}
