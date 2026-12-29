function gpu_planificar(_instrucciones){
	with control{
		var _size = array_length(_instrucciones), _plan = array_create(_size + 1, -1), i = 0, j = 0, v = 0, _ganancia = 0, _costo = 0
		if gpu_gen_forzar = GPU_FORZAR_CPU or (not gpu_gen_activa and gpu_gen_forzar != GPU_FORZAR_GPU)
			return _plan
		while i <= _size{
			v = i < _size ? gpu_valor(_instrucciones[i]) : gpu_gen_valor_olas
			if v < 0{
				i++
				continue
			}
			_ganancia = 0
			j = i
			while j <= _size{
				v = j < _size ? gpu_valor(_instrucciones[j]) : gpu_gen_valor_olas
				if v < 0
					break
				_ganancia += v
				j++
			}
			_costo = gpu_gen_bajada[gpu_gen_metodo] * (j <= _size ? 1 : (i < _size ? 3 : 2))
			if i = _size or _instrucciones[i][0] != EDITOR_INSTRUCCION_CLEAR or _instrucciones[i][4] != -1
				_costo += gpu_gen_subida[gpu_gen_metodo]
			if gpu_gen_forzar = GPU_FORZAR_GPU or _ganancia * gpu_gen_escala_cpu > _costo
				_plan[i] = j - 1
			i = j
		}
		return _plan
	}
}