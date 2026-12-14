function gpu_morfologia(_instruccion, _indice){
	with control{
		var _apertura = _instruccion[0] = EDITOR_INSTRUCCION_APERTURA, _a = gpu_superficie(xsize, ysize, $"morfologia{_indice}_a"), _b = gpu_superficie(xsize, ysize, $"morfologia{_indice}_b"), _t, _k
		gpu_pasada(sh_gen_mascara, gpu_gen_t0, _a, xsize, ysize, {u_dat1 : _instruccion[1]})
		for(_k = 0; _k < 2 * _instruccion[3]; _k++){
			gpu_pasada(sh_gen_morfologia, _a, _b, xsize, ysize, {u_dilatar : (_k < _instruccion[3]) != _apertura})
			_t = _a
			_a = _b
			_b = _t
		}
		if _apertura
			gpu_terreno_pasada(sh_gen_aplicar, {u_dat1 : _instruccion[2], u_filtro : _instruccion[1], u_invertir : 1}, {u_mascara : _a})
		else
			gpu_terreno_pasada(sh_gen_aplicar, {u_dat1 : _instruccion[1], u_filtro : _instruccion[4], u_invertir : 0}, {u_mascara : _a})
	}
}