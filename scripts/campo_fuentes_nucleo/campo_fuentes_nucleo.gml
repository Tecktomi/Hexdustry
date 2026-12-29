function campo_fuentes_nucleo(_campo, _nucleo, _fuentes){
	with control{
		var _clave = _nucleo.a + _nucleo.b * xsize, i = 0, r = 0, j = 0, _aa = 0, _bb = 0
		var len = 0
		if not _campo.agua{
			len = array_length(_nucleo.coordenadas)
			for(i = 0; i < len; i += 2)
				array_push(_fuentes, _nucleo.coordenadas[i], _nucleo.coordenadas[i + 1], _clave)
			return _fuentes
		}
		for(r = 1; r <= CAMPO_RADIO_AGUA; r++){
			_aa = _nucleo.a
			_bb = _nucleo.b
			repeat(r){
				_aa += DESFACE_A[_bb & 1, 4]
				_bb += DESFACE_B[_bb & 1, 4]
			}
			for(j = 0; j < 6; j++)
				repeat(r){
					_aa += DESFACE_A[_bb & 1, j]
					_bb += DESFACE_B[_bb & 1, j]
					if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and tag_agua[terreno[# _aa, _bb]]
						array_push(_fuentes, _aa, _bb, _clave)
				}
		}
		return _fuentes
	}
}