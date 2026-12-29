function ia_distancia_puntos(a, b, _puntos){
	var _total = 0
	var len = array_length(_puntos)
	var i = 0
	for(i = 0; i < len; i++)
		_total += ia_distancia_celdas(a, b, _puntos[i].a, _puntos[i].b)
	return _total
}
