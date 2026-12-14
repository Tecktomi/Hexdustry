function gpu_planificar(_instrucciones){
	with control{
		var _size = array_length(_instrucciones), _plan = array_create(_size + 1, -1), _i = 0, _j, _v, _ganancia, _costo
		if gpu_gen_forzar = GPU_FORZAR_CPU or (not gpu_gen_activa and gpu_gen_forzar != GPU_FORZAR_GPU)
			return _plan
		while _i <= _size{
			_v = _i < _size ? gpu_valor(_instrucciones[_i]) : gpu_gen_valor_olas
			if _v < 0{
				_i++
				continue
			}
			_ganancia = 0
			_j = _i
			while _j <= _size{
				_v = _j < _size ? gpu_valor(_instrucciones[_j]) : gpu_gen_valor_olas
				if _v < 0
					break
				_ganancia += _v
				_j++
			}
			_costo = gpu_gen_bajada[gpu_gen_metodo] * (_j <= _size ? 1 : (_i < _size ? 3 : 2))
			if _i = _size or _instrucciones[_i][0] != EDITOR_INSTRUCCION_CLEAR or _instrucciones[_i][4] != -1
				_costo += gpu_gen_subida[gpu_gen_metodo]
			if gpu_gen_forzar = GPU_FORZAR_GPU or _ganancia * gpu_gen_escala_cpu > _costo
				_plan[_i] = _j - 1
			_i = _j
		}
		return _plan
	}
}