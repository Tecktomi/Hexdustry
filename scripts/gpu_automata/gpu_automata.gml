function gpu_automata(_instruccion, _indice){
	with control{
		var _a = gpu_bits(xsize, ysize, true, $"automata{_indice}"), _b = gpu_superficie(xsize, ysize, $"automata{_indice}_b"), _t
		repeat(_instruccion[3]){
			gpu_pasada(sh_gen_automata, _a, _b, xsize, ysize, {u_umbral : _instruccion[2]})
			_t = _a
			_a = _b
			_b = _t
		}
		gpu_terreno_pasada(sh_gen_aplicar, {u_dat1 : _instruccion[1], u_filtro : _instruccion[4], u_invertir : 0}, {u_mascara : _a})
	}
}