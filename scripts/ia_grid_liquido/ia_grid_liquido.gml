function ia_grid_liquido(_liquido, _bomba){
	with control{
		if _liquido = idl_petroleo
			return ia_grid_petroleo
		return _bomba ? ia_grid_dulce : ia_grid_agua
	}
}
