function ia_receta(_rss){
	with control{
		var len = array_length(ia_recetas)
		var i = 0
		for(i = 0; i < len; i++)
			if ia_recetas[i].rss = _rss
				return ia_recetas[i]
		return undefined
	}
}
