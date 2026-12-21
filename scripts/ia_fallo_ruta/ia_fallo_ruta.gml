function ia_fallo_ruta(a, b, _rss){
	with control{
		var i, _dc, _df
		for(i = 0; i < array_length(ia_fallos); i += 4){
			if ia_fallos[i] != _rss
				continue
			if ia_fallos[i + 3] != 0 and ia_isla[# a, b] = ia_fallos[i + 3]
				return true
			_dc = abs(2 * (a - ia_fallos[i + 1]) + (b & 1) - (ia_fallos[i + 2] & 1))
			_df = abs(b - ia_fallos[i + 2])
			if max(2 * _dc, _dc + _df) <= 2 * IA_FALLO_RADIO
				return true
		}
		return false
	}
}
