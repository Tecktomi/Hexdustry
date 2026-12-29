function ia_sale(e){
	with control{
		var i = 0, _rss = 0, j = 0
		if tag_edificio_taladro_continuo[e.index]
			return ia_taladro_rss(e.a, e.b, e.dir, e.index)
		if e.index = id_refineria_de_petroleo and e.select != REFINERIA_PLASTICO
			return -1
		if e.index = id_planta_quimica
			return (e.select = 1) ? idr_explosivo : (e.select = 2 ? idr_bateria : -1)
		if e.index = id_triturador
			for(i = array_length(e.inputs) - 1; i >= 0; i--){
				if not tag_edificio_taladro_continuo[e.inputs[i].index]
					continue
				_rss = ia_sale(e.inputs[i])
				for(j = array_length(triturador_receta) - 1; j >= 0; j--)
					if triturador_receta[j, 0] = _rss
						return triturador_receta[j, 1]
			}
		return e.index = id_triturador ? -1 : ia_edificio_sale[e.index]
	}
}
