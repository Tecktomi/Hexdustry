function ia_red_emisores(){
	with control{
		if ia_version_emisores = ia_red_version
			exit
		ia_version_emisores = ia_red_version
		#region Marcar las celdas junto a emisores
			var t, _lista, i, k, e, _vecinos, _valor, aa, bb
			ds_grid_clear(ia_junto_emisor, 0)
			for(t = 0; t < array_length(ia_emisores); t++){
				_lista = edificios_jugador_index[JUGADOR_IA, ia_emisores[t]]
				for(i = array_length(_lista) - 1; i >= 0; i--){
					e = _lista[i]
					_valor = (e.index = id_taladro or e.index = id_taladro_electrico) ? ia_taladro_rss(e.a, e.b, e.dir, e.index) : ia_edificio_sale[e.index]
					_valor = (_valor >= 0) ? _valor + 1 : IA_JUNTO_TODO
					_vecinos = get_arround(e.a, e.b, e.dir, edificio_size[e.index])
					for(k = 0; k < array_length(_vecinos); k += 2){
						aa = _vecinos[k]
						bb = _vecinos[k + 1]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
							continue
						if ia_junto_emisor[# aa, bb] != 0 and ia_junto_emisor[# aa, bb] != _valor
							ia_junto_emisor[# aa, bb] = IA_JUNTO_TODO
						else
							ia_junto_emisor[# aa, bb] = _valor
					}
				}
			}
		#endregion
		ia_red_destinos()
		var _nombres = variable_struct_get_names(ia_conversiones), _libre
		for(i = array_length(_nombres) - 1; i >= 0; i--){
			_libre = ia_conversiones[$ _nombres[i]].libre
			if _libre[0] >= 0 and _libre[1] >= 0 and _libre[0] < xsize and _libre[1] < ysize
				ia_junto_emisor[# _libre[0], _libre[1]] = IA_JUNTO_TODO
		}
	}
}
