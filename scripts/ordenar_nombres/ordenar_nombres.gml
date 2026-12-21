function ordenar_nombres(_nombres, _n = array_length(_nombres)){
	var _lista = array_create(_n), _orden = array_create(_n, 0), a
	for(a = 0; a < _n; a++)
		_lista[a] = {
			name : _nombres[a],
			index : a
		}
	array_sort(_lista, sort_order)
	for(a = 0; a < _n; a++)
		_orden[a] = _lista[a].index
	return _orden
}
