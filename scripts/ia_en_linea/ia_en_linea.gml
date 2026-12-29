function ia_en_linea(_lista){
	with control{
		var _mascara = 0, _cintas = array_create(0, null_edificio), i = 0
		for(i = array_length(_lista) - 1; i >= 0; i--)
			if ia_subproducto[_lista[i]] >= 0 and array_length(edificios_jugador_index[JUGADOR_IA, ia_subproducto[_lista[i]]]) > 0
				_mascara |= 1 << _lista[i]
		if _mascara = 0
			return false
		_cintas = ia_cintas()
		for(i = array_length(_cintas) - 1; i >= 0; i--)
			if ia_grid_camino[# _cintas[i].a, _cintas[i].b] & _mascara
				return true
		return false
	}
}
