function ordenar_nombres(_nombres, n = array_length(_nombres)){
	var _lista = array_create(n), _orden = array_create(n, 0), a = 0
	for(a = 0; a < n; a++)
		_lista[a] = {
			name : _nombres[a],
			index : a
		}
	array_sort(_lista, sort_order)
	for(a = 0; a < n; a++)
		_orden[a] = _lista[a].index
	return _orden
}
