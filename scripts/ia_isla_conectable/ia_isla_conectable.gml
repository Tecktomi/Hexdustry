function ia_isla_conectable(a, b, _destino, _tiles_usados, _rss){
	with control{
		var _estado = array_create(array_length(ia_isla_pasos), 0), _cola = [ia_isla[# a, b]], i, j, _pasos, _isla
		for(i = 0; i < array_length(_destino); i += 2)
			_estado[ia_isla[# _destino[i], _destino[i + 1]]] = 1
		if _estado[_cola[0]] = 1
			return true
		_estado[_cola[0]] = 2
		for(i = 0; i < array_length(_cola); i++){
			_pasos = ia_isla_pasos[_cola[i]]
			for(j = 0; j < array_length(_pasos); j++){
				_isla = ia_isla[# _pasos[j].a, _pasos[j].b]
				if _estado[_isla] = 2 or not ia_puente_libre(_pasos[j], _tiles_usados, _rss)
					continue
				if _estado[_isla] = 1
					return true
				_estado[_isla] = 2
				array_push(_cola, _isla)
			}
		}
		return false
	}
}
