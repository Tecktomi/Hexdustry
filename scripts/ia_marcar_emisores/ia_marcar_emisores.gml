function ia_marcar_emisores(){
	with control{
		var _tipos = [id_horno, id_enrutador, id_selector, id_taladro, id_tunel, id_tunel_salida], t, _lista, i, k, e, _vecinos, _valor, _aa, _bb
		ds_grid_clear(ia_junto_emisor, 0)
		for(t = 0; t < array_length(_tipos); t++){
			_lista = edificios_jugador_index[JUGADOR_IA, _tipos[t]]
			for(i = array_length(_lista) - 1; i >= 0; i--){
				e = _lista[i]
				_valor = IA_JUNTO_TODO
				if e.index = id_taladro{
					_valor = ia_taladro_rss(e.a, e.b, e.dir)
					_valor = (_valor >= 0) ? _valor + 1 : IA_JUNTO_TODO
				}
				_vecinos = get_arround(e.a, e.b, e.dir, edificio_size[e.index])
				for(k = 0; k < array_length(_vecinos); k += 2){
					_aa = _vecinos[k]
					_bb = _vecinos[k + 1]
					if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize
						continue
					if ia_junto_emisor[# _aa, _bb] != 0 and ia_junto_emisor[# _aa, _bb] != _valor
						ia_junto_emisor[# _aa, _bb] = IA_JUNTO_TODO
					else
						ia_junto_emisor[# _aa, _bb] = _valor
				}
			}
		}
	}
}
