function ia_energia_cola(_tiles_usados){
	with control{
		var i = 0, q = array_create(0, 0)
		for(i = ia_siguiente_consumo(array_length(ia_build_queue) - 1); i >= 0; i = ia_siguiente_consumo(i - 1)){
			q = ia_build_queue[i]
			if not ia_plan_energia(q[0], q[1], q[2], q[3], _tiles_usados)
				return false
		}
		return true
	}
}