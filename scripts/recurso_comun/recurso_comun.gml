function recurso_comun(_rss, index){
	with control{
		if tag_edificio_piedra[index]{
			if tag_recurso_piedra[_rss]
				return idr_piedra
			if tag_recurso_arena[_rss]
				return idr_arena
		}
		if tag_edificio_uranio[index] and tag_recurso_uranio[_rss]
			return idr_uranio_bruto
		return _rss
	}
}