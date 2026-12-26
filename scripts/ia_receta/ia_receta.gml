function ia_receta(_rss){
	with control{
		var len_ia_recetas = array_length(ia_recetas)
		for(var i = 0; i < len_ia_recetas; i++)
			if ia_recetas[i].rss = _rss
				return ia_recetas[i]
		return undefined
	}
}
