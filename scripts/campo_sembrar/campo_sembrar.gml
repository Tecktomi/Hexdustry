function campo_sembrar(_campo, _fuentes){
	with control{
		var _cubos = [array_create(0, 0)], i = 0, a = 0, b = 0
		var len = array_length(_fuentes)
		for(i = 0; i < len; i += FUENTE_SIZE){
			a = _fuentes[i]
			b = _fuentes[i + 1]
			if _campo.dis[# a, b] > 0 or _fuentes[i + 2] < _campo.lab[# a, b]{
				_campo.dis[# a, b] = 0
				_campo.lab[# a, b] = _fuentes[i + 2]
				array_push(_cubos[0], a + b * xsize)
			}
		}
		campo_propagar(_campo, _cubos, 0)
	}
}
