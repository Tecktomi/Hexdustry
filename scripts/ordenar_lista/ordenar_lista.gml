function ordenar_lista(_lista, _puntero){
	var i = 0
	array_sort(_lista, method({puntero : _puntero}, function(_x, _y){
		return _x.punteros[puntero] - _y.punteros[puntero]
	}))
	for(i = array_length(_lista) - 1; i >= 0; i--)
		_lista[i].punteros[_puntero] = i
}
