function campo_orden(_equipo, _agua, a, b){
	with control{
		var i, _campo
		a = clamp(a, 0, xsize - 1)
		b = clamp(b, 0, ysize - 1)
		var len_campos = array_length(campos)
		for(i = 0; i < len_campos; i++){
			_campo = campos[i]
			if _campo.a = a and _campo.b = b and _campo.equipo = _equipo and _campo.agua = _agua{
				_campo.usos++
				return _campo
			}
		}
		_campo = campo_crear(_equipo, _agua, a, b)
		_campo.usos++
		return _campo
	}
}