function ia_puente_libre(_puente, _tiles_usados, _rss, _inverso = false){
	with control{
		var _ea = _puente.ea, _eb = _puente.eb, _sa = _puente.sa, _sb = _puente.sb, dir = _puente.dir, _aa = 0, _bb = 0, f = array_create(0, 0), _lado = 0
		var e = null_edificio
		if edificio_bool[# _ea, _eb] or edificio_bool[# _sa, _sb] or _tiles_usados[# _ea, _eb] or _tiles_usados[# _sa, _sb]
			return false
		if ia_contacto_ajeno(_inverso ? _sa : _ea, _inverso ? _sb : _eb, _rss, _tiles_usados)
			return false
		for(_lado = -1; _lado <= 1; _lado += 2){
			f = _inverso ? next_to(_ea, _eb, (dir + 3 + _lado) mod 6) : next_to(_sa, _sb, (dir + _lado + 6) mod 6)
			if f[0] >= 0 and f[1] >= 0 and f[0] < xsize and f[1] < ysize and (_tiles_usados[# f[0], f[1]] or (edificio_bool[# f[0], f[1]] and edificio_id[# f[0], f[1]].index != id_nucleo))
				return false
		}
		_aa = _ea
		_bb = _eb
		repeat(2){
			repeat(2 * IA_PUENTE_ALCANCE){
				_lado = _aa + DESFACE_A[_bb & 1, dir]
				_bb += DESFACE_B[_bb & 1, dir]
				_aa = _lado
				if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize
					break
				if edificio_bool[# _aa, _bb]{
					e = edificio_id[# _aa, _bb]
					if tag_edificio_tunel[e.index] and (e.dir mod 3) = (dir mod 3)
						return false
				}
			}
			_aa = _sa
			_bb = _sb
			dir = (dir + 3) mod 6
		}
		return true
	}
}
