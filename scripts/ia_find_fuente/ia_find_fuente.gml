function ia_find_fuente(_tipos, _tiles_usados, _cerca = undefined){
	with control{
		var r = {flag : false, valor : infinity}, i, j, k, p, q, _rss
		for(i = 0; i < array_length(_tipos); i++){
			_rss = _tipos[i]
			if is_undefined(ia_productor[_rss]) or ia_subproducto[_rss] >= 0 and array_length(ia_vetas[_rss]) = 0
				continue
			k = array_get_index(ore_recurso, _rss)
			if k >= 0{
				q = ia_find_rss(k, _tiles_usados, false, _cerca)
				if not q.flag
					continue
				q.rss = _rss
				q.sale = _rss
				q.index = id_taladro
				return q
			}
			q = ia_find_terreno(_rss, _tiles_usados, -1, r.valor, _cerca)
			if q.flag{
				r = q
				r.sale = _rss
			}
			for(j = 0; j < array_length(ia_procesos[_rss]); j++){
				p = ia_procesos[_rss][j]
				if not ia_desbloqueado(p[1])
					continue
				q = ia_find_terreno(p[0], _tiles_usados, p[1], r.valor - IA_PROCESO_PENALIZACION, _cerca)
				if q.flag{
					r = q
					r.sale = _rss
				}
			}
		}
		if r.flag{
			r.index = id_taladro_electrico
			#region Colocar el taladro y el procesador
				var _size = edificio_size[id_taladro_electrico], _salida
				array_push(ia_build_queue, [id_taladro_electrico, r.dir, r.ta, r.tb])
				ia_reclamar_chunk(r.ta, r.tb, r.rss + 1)
				ia_marcar_celdas(get_size(r.ta, r.tb, r.dir, _size), _tiles_usados, true)
				if r.proc >= 0{
					array_push(ia_build_queue, [r.proc, r.pd, r.pa, r.pb])
					ia_marcar_celdas(get_size(r.pa, r.pb, r.pd, edificio_size[r.proc]), _tiles_usados, true)
					ia_marcar_celdas(get_arround(r.ta, r.tb, r.dir, _size), _tiles_usados, true)
					_salida = _tiles_usados[# r.a, r.b]
					ia_marcar_celdas(get_arround(r.pa, r.pb, r.pd, edificio_size[r.proc]), _tiles_usados, true)
					_tiles_usados[# r.a, r.b] = _salida
				}
			#endregion
		}
		return r
	}
}
