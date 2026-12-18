function campo_fuentes_nucleo(_campo, _nucleo, _fuentes){
	with control{
		var _clave = _nucleo.a + _nucleo.b * xsize, _i, _r, _j, _aa, _bb
		if not _campo.agua{
			for(_i = 0; _i < array_length(_nucleo.coordenadas); _i += 2)
				array_push(_fuentes, _nucleo.coordenadas[_i], _nucleo.coordenadas[_i + 1], _clave)
			return _fuentes
		}
		for(_r = 1; _r <= CAMPO_RADIO_AGUA; _r++){
			_aa = _nucleo.a
			_bb = _nucleo.b
			repeat(_r){
				_aa += DESFACE_A[_bb & 1, 4]
				_bb += DESFACE_B[_bb & 1, 4]
			}
			for(_j = 0; _j < 6; _j++)
				repeat(_r){
					_aa += DESFACE_A[_bb & 1, _j]
					_bb += DESFACE_B[_bb & 1, _j]
					if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and tag_agua[terreno[# _aa, _bb]]
						array_push(_fuentes, _aa, _bb, _clave)
				}
		}
		return _fuentes
	}
}