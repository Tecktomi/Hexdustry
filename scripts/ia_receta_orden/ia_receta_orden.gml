function ia_receta_orden(_orden){
	with control{
		if _orden[0] = ia_queue_producir
			return ia_receta(_orden[1])
		return _orden[0] = ia_queue_mejorar ? ia_receta_mejora[_orden[1]] : null_receta
	}
}
