function ia_agrupar_entradas(_lista){
	with control{
		var _grupos = array_create(0, array_create(0, 0)), _piedras = array_create(0, 0), _arenas = array_create(0, 0), _len = array_length(_lista), _grupo = array_create(0, 0), i = 0
		for(i = 0; i < _len; i++){
			_grupo = tag_recurso_piedra[_lista[i]] ? _piedras : (tag_recurso_arena[_lista[i]] ? _arenas : array_create(0, 0))
			if array_length(_grupo) = 0
				array_push(_grupos, _grupo)
			array_push(_grupo, _lista[i])
		}
		return _grupos
	}
}
