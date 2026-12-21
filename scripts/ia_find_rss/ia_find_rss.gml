function ia_find_rss(_ore, _tiles_usados, _al_nucleo = true){
	with control{
		var len = array_length(ia_ores[_ore]), a = 0, b = 0, dir = 0, dis = infinity, temp_complex, temp_list, i, j, k, aa = 0, bb = 0, sa, sb, intento, flag = false, _rss = ore_recurso[_ore], _vecinos = 0, _apto, _lista
		for(i = 0; i < len and not flag; i++){
			temp_complex = ia_ores[_ore, i]
			a = temp_complex[0]
			b = temp_complex[1]
			dir = irandom(1)
			for(intento = 0; intento < 2 and not flag; intento++){
				if check_colision(a, b, id_taladro, dir) and ia_permitido(id_taladro, dir, a, b){
					temp_list = get_size(a, b, dir, edificio_size[id_taladro])
					_apto = (ia_taladro_rss(a, b, dir) = _rss)
					for(k = 0; k < array_length(temp_list) and _apto; k += 2)
						if _tiles_usados[# temp_list[k], temp_list[k + 1]]
							_apto = false
					if _apto{
						_vecinos = ia_vecinos_receptores(temp_list, _rss)
						_apto = (_vecinos >= 0)
					}
					if _apto{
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
								flag = true
							}
						}
						if not flag and _al_nucleo and _vecinos = 1{
							dis = 0
							aa = a
							bb = b
							flag = true
						}
					}
				}
				if not flag
					dir = 1 - dir
			}
		}
		if not flag
			return {a : 0, b : 0, dir : 0, flag : false, dis : 0, ta : 0, tb : 0, conectado : false}
		array_push(ia_build_queue, [id_taladro, dir, a, b])
		_lista = ia_ores[_ore]
		temp_list = get_size(a, b, dir, edificio_size[id_taladro])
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
		return {a : aa, b : bb, dir : dir, flag : flag, dis : dis, ta : a, tb : b, conectado : (_vecinos = 1)}
	}
}
