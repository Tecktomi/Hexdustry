function gpu_automata(_instruccion, _indice){
	with control{
		var a = gpu_bits(xsize, ysize, true, $"automata{_indice}"), b = gpu_superficie(xsize, ysize, $"automata{_indice}b"), t = 0
		repeat(_instruccion[3]){
			gpu_pasada(sh_gen_automata, a, b, xsize, ysize, {u_umbral : _instruccion[2]})
			t = a
			a = b
			b = t
		}
		gpu_terreno_pasada(sh_gen_aplicar, {u_dat1 : _instruccion[1], u_filtro : _instruccion[4], u_invertir : 0}, {u_mascara : a})
	}
}