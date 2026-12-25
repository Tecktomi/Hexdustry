function ia_plan_energia(_index, _dir, _a, _b, _tiles_usados, _local = false, _plan = undefined){
	with control{
		if (is_undefined(_plan) or is_undefined(_plan.central)) and ia_usar_central(_index, _dir, _a, _b, _tiles_usados)
			return true
		if not _local{
			var r = ia_plan_central(edificio_energia_consumo[_index], _a, _b, _tiles_usados, _plan)
			if is_undefined(r)
				return undefined
			if r and ia_usar_central(_index, _dir, _a, _b, _tiles_usados)
				return true
		}
		return ia_plan_generadores(edificio_energia_consumo[_index], _index, _dir, _a, _b, _tiles_usados)
	}
}
