function ia_receta(_rss){
	with control{
		for(var i = 0; i < array_length(ia_recetas); i++)
			if ia_recetas[i].rss = _rss
				return ia_recetas[i]
		return undefined
	}
}
