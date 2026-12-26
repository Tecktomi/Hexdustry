function ia_orillas_libres(_ruta, _tiles_usados){
	with control{
		var i, j, k, w, _nueva, _lista = array_create(0, 0)
		var len_ruta_2 = array_length(_ruta)
		for(i = 0; i < len_ruta_2; i += 3)
			for(j = 0; j < 6; j++){
				w = next_to(_ruta[i], _ruta[i + 1], j)
				if not ia_tuberia_libre(w[0], w[1], _tiles_usados) or not tag_agua_baja[terreno[# w[0], w[1]]] or ia_reservado[# w[0], w[1]] or check_tile_usado(w[0], w[1], _lista)
					continue
				_nueva = true
				var len_ruta = array_length(_ruta)
				for(k = 0; k < len_ruta and _nueva; k += 3)
					_nueva = _ruta[k] != w[0] or _ruta[k + 1] != w[1]
				if _nueva
					array_push(_lista, w[0], w[1])
			}
		return _lista
	}
}
