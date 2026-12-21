function ia_puente(a, b, dir){
	with control{
		var _ea = a + DESFACE_A[b & 1, dir], _eb = b + DESFACE_B[b & 1, dir], _sa, _sb, _fa, _fb, _n, _aa, _flag = false
		if _ea < 0 or _eb < 0 or _ea >= xsize or _eb >= ysize or not terreno_cinta[terreno[# _ea, _eb]]
			return undefined
		_sa = _ea + DESFACE_A[_eb & 1, dir]
		_sb = _eb + DESFACE_B[_eb & 1, dir]
		if _sa < 0 or _sb < 0 or _sa >= xsize or _sb >= ysize or terreno_cinta[terreno[# _sa, _sb]]
			return undefined
		for(_n = 2; _n <= IA_PUENTE_ALCANCE and not _flag; _n++){
			_aa = _sa + DESFACE_A[_sb & 1, dir]
			_sb += DESFACE_B[_sb & 1, dir]
			_sa = _aa
			_fa = _sa + DESFACE_A[_sb & 1, dir]
			_fb = _sb + DESFACE_B[_sb & 1, dir]
			if _fa < 0 or _fb < 0 or _fa >= xsize or _fb >= ysize
				return undefined
			_flag = terreno_cinta[terreno[# _sa, _sb]] and terreno_cinta[terreno[# _fa, _fb]]
		}
		if not _flag
			return undefined
		return {dir : dir, ea : _ea, eb : _eb, sa : _sa, sb : _sb, a : _fa, b : _fb, largo : _n + 1}
	}
}
