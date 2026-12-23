function ia_distancia_puntos(a, b, _puntos){
	var _total = 0
	for(var i = 0; i < array_length(_puntos); i++)
		_total += ia_distancia_celdas(a, b, _puntos[i].a, _puntos[i].b)
	return _total
}
