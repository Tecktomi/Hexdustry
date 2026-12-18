function campo_orden(_equipo, _agua, _a, _b){
	with control{
		var _i, _campo
		_a = clamp(_a, 0, xsize - 1)
		_b = clamp(_b, 0, ysize - 1)
		for(_i = 0; _i < array_length(campos); _i++){
			_campo = campos[_i]
			if _campo.a = _a and _campo.b = _b and _campo.equipo = _equipo and _campo.agua = _agua{
				_campo.usos++
				return _campo
			}
		}
		_campo = campo_crear(_equipo, _agua, _a, _b)
		_campo.usos++
		return _campo
	}
}