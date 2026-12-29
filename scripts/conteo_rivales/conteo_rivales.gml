function conteo_rivales(_equipo, _dato){
	with control{
		var a = 0, _total = 0
		for(a = 0; a < EQUIPO_LIMIT; a++)
			if aliados[# a, _equipo]
				_total += jugador_conteo[# a, _dato]
		return _total
	}
}
