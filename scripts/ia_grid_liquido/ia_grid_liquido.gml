function ia_grid_liquido(_liquido, _bomba){
	with control{
		if _liquido = idl_petroleo
			return ia_grid_petroleo
		if _liquido = idl_agua_salada
			return ia_grid_salada
		if _liquido = idl_acido
			return ia_grid_acido
		return _bomba ? ia_grid_dulce : ia_grid_agua
	}
}
