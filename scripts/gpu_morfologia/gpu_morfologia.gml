function gpu_morfologia(_instruccion, _indice){
	with control{
		var _apertura = _instruccion[0] = EDITOR_INSTRUCCION_APERTURA, a = gpu_superficie(xsize, ysize, $"morfologia{_indice}a"), b = gpu_superficie(xsize, ysize, $"morfologia{_indice}b"), t = 0, k = 0
		gpu_pasada(sh_gen_mascara, gpu_gen_t0, a, xsize, ysize, {u_dat1 : _instruccion[1]})
		for(k = 0; k < 2 * _instruccion[3]; k++){
			gpu_pasada(sh_gen_morfologia, a, b, xsize, ysize, {u_dilatar : (k < _instruccion[3]) != _apertura})
			t = a
			a = b
			b = t
		}
		if _apertura
			gpu_terreno_pasada(sh_gen_aplicar, {u_dat1 : _instruccion[2], u_filtro : _instruccion[1], u_invertir : 1}, {u_mascara : a})
		else
			gpu_terreno_pasada(sh_gen_aplicar, {u_dat1 : _instruccion[1], u_filtro : _instruccion[4], u_invertir : 0}, {u_mascara : a})
	}
}