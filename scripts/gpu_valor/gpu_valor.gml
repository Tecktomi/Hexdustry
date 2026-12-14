function gpu_valor(_instruccion){
	with control{
		var _tipo = _instruccion[0]
		if _tipo = EDITOR_INSTRUCCION_PERLIN and (_instruccion[2] < 0 or _instruccion[2] > GPU_OCTAVA_MAX or _instruccion[2] != floor(_instruccion[2]))
			return -1
		if (_tipo = EDITOR_INSTRUCCION_PERLIN or _tipo = EDITOR_INSTRUCCION_CONTORNO) and (_instruccion[3] < 0 or _instruccion[3] > GPU_UMBRAL_MAX or _instruccion[3] != floor(_instruccion[3]))
			return -1
		if _tipo = EDITOR_INSTRUCCION_AUTOMATA
			return gpu_gen_valor[_tipo] + gpu_gen_valor_iteracion * _instruccion[3]
		if _tipo = EDITOR_INSTRUCCION_APERTURA or _tipo = EDITOR_INSTRUCCION_CIERRE
			return _instruccion[3] < 0 or _instruccion[3] != floor(_instruccion[3]) ? -1 : gpu_gen_valor[_tipo] + gpu_gen_valor_morfologia * _instruccion[3]
		if _tipo = EDITOR_INSTRUCCION_CLEAR and _instruccion[4] != -1
			return gpu_gen_valor_filtro
		return gpu_gen_valor[_tipo]
	}
}