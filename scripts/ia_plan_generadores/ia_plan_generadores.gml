function ia_plan_generadores(_pide, _index, _dir, _a, _b, _tiles_usados){
	with control{
		var _n = ceil(_pide / -edificio_energia_consumo[id_generador]), _carbon = ia_find_rss(ido_carbon, _tiles_usados, false, [_a, _b]), _centro = edificio_centro(_index, _dir, _a, _b), _gen = [], _fuentes = [], _anillo, _ma, _mb, _min, _d, _xy, i, aa, bb
		if not _carbon.flag
			return false
		_anillo = get_arround(_carbon.ta, _carbon.tb, _carbon.dir, edificio_size[id_taladro])
		repeat(_n){
			_ma = -1
			_mb = -1
			_min = infinity
			for(i = 0; i < array_length(_anillo); i += 2){
				aa = _anillo[i]
				bb = _anillo[i + 1]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _tiles_usados[# aa, bb] or not check_colision(aa, bb, id_generador, 0) or not ia_permitido(id_generador, 0, aa, bb)
					continue
				if array_length(_gen) > 0 and ia_contactos(aa, bb, _gen) = 0
					continue
				_xy = abtoxy(aa, bb)
				_d = point_distance(_xy[0], _xy[1], _centro[0], _centro[1])
				if _d < _min{
					_min = _d
					_ma = aa
					_mb = bb
				}
			}
			if _ma < 0
				break
			array_push(_gen, _ma, _mb)
			_xy = abtoxy(_ma, _mb)
			array_push(_fuentes, _ma, _mb, _xy[0], _xy[1], false)
			array_push(ia_build_queue, [id_generador, 0, _ma, _mb])
			_tiles_usados[# _ma, _mb] = true
		}
		if array_length(_gen) = 0
			return false
		#region Sin cables si algún generador toca el edificio
			_anillo = get_size(_a, _b, _dir, edificio_size[_index])
			for(i = 0; i < array_length(_gen); i += 2)
				if ia_contactos(_gen[i], _gen[i + 1], _anillo) > 0
					return true
		#endregion
		return ia_cables(_fuentes, _index, _dir, _a, _b, _tiles_usados)
	}
}
