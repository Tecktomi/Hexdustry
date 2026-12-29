function ia_puerto_rutas(_a, _b){
	with control{
		var n = 0, i = 0, q = array_create(0, 0)
		for(i = array_length(ia_rutas_mula) - 1; i >= 0; i--){
			q = ia_rutas_mula[i]
			n += (q[5] = _a and q[6] = _b)
		}
		for(i = array_length(ia_build_queue) - 1; i >= ia_build_pos; i--){
			q = ia_build_queue[i]
			n += (q[0] = -5 and q[6] = _a and q[7] = _b)
		}
		return n
	}
}
