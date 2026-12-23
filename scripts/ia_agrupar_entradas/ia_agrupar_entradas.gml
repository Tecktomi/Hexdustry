function ia_agrupar_entradas(_lista){
	with control{
		var _grupos = [], _piedras = -1, i
		for(i = 0; i < array_length(_lista); i++)
			if tag_recurso_piedra[_lista[i]]{
				if _piedras < 0{
					_piedras = array_length(_grupos)
					array_push(_grupos, [])
				}
				array_push(_grupos[_piedras], _lista[i])
			}
			else
				array_push(_grupos, [_lista[i]])
		return _grupos
	}
}
