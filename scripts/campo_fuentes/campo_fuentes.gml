function campo_fuentes(_campo){
	with control{
		var _fuentes = array_create(0, 0), i = 0, _nucleo = null_edificio
		if _campo.a >= 0
			return [_campo.a, _campo.b, 0]
		for(i = array_length(edificios_index[id_nucleo]) - 1; i >= 0; i--){
			_nucleo = edificios_index[id_nucleo][i]
			if aliados[# _campo.equipo, _nucleo.jugador]
				campo_fuentes_nucleo(_campo, _nucleo, _fuentes)
		}
		return _fuentes
	}
}