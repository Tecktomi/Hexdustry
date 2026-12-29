function ia_con_mula(_pos, a, b, _recursos = undefined){
	with control{
		var i = 0, q = array_create(0, 0)
		for(i = array_length(ia_rutas_mula) - 1; i >= 0; i--){
			q = ia_rutas_mula[i]
			if q[_pos] = a and q[_pos + 1] = b and (is_undefined(_recursos) or array_contains(_recursos, q[0]))
				return true
		}
		for(i = array_length(ia_build_queue) - 1; i >= ia_build_pos; i--){
			q = ia_build_queue[i]
			if q[0] = -5 and q[_pos + 1] = a and q[_pos + 2] = b and (is_undefined(_recursos) or array_contains(_recursos, q[1]))
				return true
		}
		return false
	}
}