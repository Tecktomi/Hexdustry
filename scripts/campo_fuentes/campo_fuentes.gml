function campo_fuentes(_campo){
	with control{
		var _fuentes = [], _i, _nucleo
		if _campo.a >= 0
			return [_campo.a, _campo.b, 0]
		for(_i = array_length(edificios_index[id_nucleo]) - 1; _i >= 0; _i--){
			_nucleo = edificios_index[id_nucleo][_i]
			if aliados[# _campo.equipo, _nucleo.jugador]
				campo_fuentes_nucleo(_campo, _nucleo, _fuentes)
		}
		return _fuentes
	}
}