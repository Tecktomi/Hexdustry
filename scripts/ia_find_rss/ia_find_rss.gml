function ia_find_rss(_ore, _tiles_usados, _al_nucleo = true){
	with control{
		var len = array_length(ia_ores[_ore]), a = 0, b = 0, dir = 0, dis = infinity, temp_complex, temp_list, i, j, k, aa = 0, bb = 0, sa, sb, intento, flag = false
		for(i = 0; i < len and not flag; i++){
			temp_complex = ia_ores[_ore, i]
			a = temp_complex[0]
			b = temp_complex[1]
			dir = irandom(1)
			for(intento = 0; intento < 2 and not flag; intento++){
				if check_colision(a, b, id_taladro, dir) and ia_permitido(id_taladro, dir, a, b){
					temp_list = get_arround(a, b, dir, edificio_size[id_taladro])
					for(k = 0; k < array_length(temp_list); k += 2){
						sa = temp_list[k]
						sb = temp_list[k + 1]
						if sa < 0 or sb < 0 or sa >= xsize or sb >= ysize or _tiles_usados[# sa, sb] or ia_grid_real[# sa, sb] >= dis
							continue
						if (_al_nucleo and check_tile_usado(sa, sb, ia_tiles_nucleo)) or (not edificio_bool[# sa, sb] and terreno_cinta[terreno[# sa, sb]] and not ia_junto_horno[# sa, sb]){
							dis = ia_grid_real[# sa, sb]
							aa = sa
							bb = sb
							flag = true
						}
					}
				}
				if not flag
					dir = 1 - dir
			}
		}
		if not flag
			return {a : 0, b : 0, dir : 0, flag : false, dis : 0}
		array_push(ia_build_queue, [id_taladro, dir, a, b])
		temp_list = get_size(a, b, dir, edificio_size[id_taladro])
		for(i = 0; i < array_length(temp_list);){
			sa = temp_list[i++]
			sb = temp_list[i++]
			for(j = 0; j < array_length(ia_ores[_ore]); j++)
				if sa = ia_ores[_ore, j][0] and sb = ia_ores[_ore, j][1]
					array_delete(ia_ores[_ore], j--, 1)
			_tiles_usados[# sa, sb] = true
		}
		return {a : aa, b : bb, dir : dir, flag : flag, dis : dis}
	}
}