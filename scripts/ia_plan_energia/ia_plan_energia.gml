function ia_plan_energia(_index, _dir, a, b, _tiles_usados, _local = false, _plan = undefined){
	with control{
		var r = false
		if (is_undefined(_plan) or is_undefined(_plan.central)) and ia_usar_central(_index, _dir, a, b, _tiles_usados)
			return true
		if not _local{
			r = ia_plan_central(ia_consumo[_index], a, b, _tiles_usados, _plan)
			if is_undefined(r)
				return undefined
			if r and ia_usar_central(_index, _dir, a, b, _tiles_usados)
				return true
		}
		return ia_plan_generadores(ia_consumo[_index], _index, _dir, a, b, _tiles_usados)
	}
}
