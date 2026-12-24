function ia_puente(a, b, dir, _tiles_usados = undefined){
	with control{
		var _ea = a + DESFACE_A[b & 1, dir], _eb = b + DESFACE_B[b & 1, dir], _fa = _ea, _fb = _eb, _sa, _sb, _n, _antes = false, _libre
		for(_n = 0; _n <= IA_PUENTE_ALCANCE + 1; _n++){
			if _n > 0{
				_sa = _fa
				_sb = _fb
				_fa = _sa + DESFACE_A[_sb & 1, dir]
				_fb = _sb + DESFACE_B[_sb & 1, dir]
			}
			if _fa < 0 or _fb < 0 or _fa >= xsize or _fb >= ysize
				return undefined
			_libre = terreno_cinta[terreno[# _fa, _fb]] and (is_undefined(_tiles_usados) or not (edificio_bool[# _fa, _fb] or _tiles_usados[# _fa, _fb]))
			if (_n = 0) != _libre and _n < 2
				return undefined
			if _antes and _libre
				return {dir : dir, ea : _ea, eb : _eb, sa : _sa, sb : _sb, a : _fa, b : _fb, largo : _n + 1}
			_antes = _libre and _n > 0
		}
		return undefined
	}
}
