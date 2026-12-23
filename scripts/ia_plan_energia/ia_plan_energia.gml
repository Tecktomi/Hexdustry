function ia_plan_energia(_index, _dir, _a, _b, _tiles_usados, _local = false){
	with control{
		if ia_usar_central(_index, _dir, _a, _b, _tiles_usados)
			return true
		if IA_CENTRALES and not _local and ia_plan_central(edificio_energia_consumo[_index], _a, _b, _tiles_usados) and ia_usar_central(_index, _dir, _a, _b, _tiles_usados)
			return true
		return ia_plan_generadores(edificio_energia_consumo[_index], _index, _dir, _a, _b, _tiles_usados)
	}
}
