function campo_agregar_fuente(_campo, _nucleo){
	with control{
		var _fuentes = campo_fuentes_nucleo(_campo, _nucleo, []), _cubos = [[]], _i, _a, _b
		for(_i = 0; _i < array_length(_fuentes); _i += FUENTE_SIZE){
			_a = _fuentes[_i]
			_b = _fuentes[_i + 1]
			if _campo.dis[# _a, _b] > 0 or _fuentes[_i + 2] < _campo.lab[# _a, _b]{
				_campo.dis[# _a, _b] = 0
				_campo.lab[# _a, _b] = _fuentes[_i + 2]
				array_push(_cubos[0], _a + _b * xsize)
			}
		}
		campo_propagar(_campo, _cubos, 0)
	}
}