function gpu_perlin(_instruccion, _indice){
	with control{
		var _contorno = _instruccion[0] = EDITOR_INSTRUCCION_CONTORNO, _octava = _contorno ? 0 : _instruccion[2], _escala = power(4, _octava), _xs = 2 * xsize + 2, _ys = ysize + 1, _dims = array_create(0, array_create(2, 0)), _bits = array_create(0, null_surface), k = 0, _prev = -1, _sup = 0, _campo = 0, _sw = xsize, _sh = ysize, _nw = 0, _nh = 0, r = 0
		for(k = 0; k <= _octava; k++){
			_xs = ceil(_xs / 2) + 1
			_ys = ceil(_ys / 2) + 1
			array_push(_dims, [_xs, _ys])
			array_push(_bits, gpu_bits(_xs, _ys, false, $"perlin{_indice}_{k}"))
		}
		for(k = _octava; k >= 0; k--){
			_sup = gpu_superficie(_dims[k][0], _dims[k][1], $"perlin{_indice}_nivel{k}")
			gpu_pasada(sh_gen_perlin_nivel, _bits[k], _sup, _dims[k][0], _dims[k][1], {u_escala : _escala, u_hay_prev : _prev != -1}, _prev = -1 ? {} : {u_prev : _prev})
			_prev = _sup
		}
		_campo = gpu_superficie(xsize, ysize, $"perlin{_indice}_campo")
		gpu_pasada(sh_gen_perlin_final, _prev, _campo, xsize, ysize, {u_escala : _escala, u_disco : _contorno, u_centro : [2 * xsize + 2, ysize], u_med2 : 2 * min(xsize + 1, ysize / 2)})
		_prev = _campo
		while _sw > 1 or _sh > 1{
			_nw = ceil(_sw / 4)
			_nh = ceil(_sh / 4)
			_sup = gpu_superficie(_nw, _nh, $"perlin{_indice}_max{r++}")
			gpu_pasada(sh_gen_max, _prev, _sup, _nw, _nh, {u_dims_in : [_sw, _sh]})
			_prev = _sup
			_sw = _nw
			_sh = _nh
		}
		gpu_terreno_pasada(sh_gen_umbral, {u_dat1 : _instruccion[1], u_dat3 : _instruccion[3], u_filtro : _instruccion[4]}, {u_campo : _campo, u_maxtex : _prev})
	}
}