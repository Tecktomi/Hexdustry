function ia_distancia_puntos(a, b, _puntos){
	var _total = 0
	var len_puntos = array_length(_puntos)
	for(var i = 0; i < len_puntos; i++)
		_total += ia_distancia_celdas(a, b, _puntos[i].a, _puntos[i].b)
	return _total
}
