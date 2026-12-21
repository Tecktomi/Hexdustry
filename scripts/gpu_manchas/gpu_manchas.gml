function gpu_manchas(_instruccion, _indice){
	with control{
		var _bytes = 4 * xsize * ysize, _buf = gpu_buffer(_bytes, "manchas"), _centros = gpu_superficie(xsize, ysize, $"manchas{_indice}"), _mascara = gpu_superficie(xsize, ysize, $"manchas{_indice}_b"), _a, _b, _aa, _bb, _c, _largo = _instruccion[2]
		buffer_fill(_buf, 0, buffer_u32, 0xFF000000, _bytes)
		repeat(ceil(_instruccion[3] * xsize * ysize / 10000)){
			_a = irandom(xsize - 1)
			_b = irandom(ysize - 1)
			repeat(_largo){
				buffer_poke(_buf, 4 * (_b * xsize + _a), buffer_u8, 1)
				_c = irandom(5)
				repeat(2){
					_aa = _a + DESFACE_A[_b & 1, _c]
					_bb = _b + DESFACE_B[_b & 1, _c]
					if _aa < 0 or _bb < 0 or _aa >= xsize or _bb >= ysize{
						_c = (_c + 3) mod 6
						_aa = _a + DESFACE_A[_b & 1, _c]
						_bb = _b + DESFACE_B[_b & 1, _c]
					}
					_a = _aa
					_b = _bb
				}
			}
		}
		draw_flush()
		buffer_set_surface(_buf, _centros, 0)
		gpu_pasada(sh_gen_morfologia, _centros, _mascara, xsize, ysize, {u_dilatar : true})
		gpu_terreno_pasada(sh_gen_aplicar, {u_dat1 : _instruccion[1], u_filtro : _instruccion[4], u_invertir : 0}, {u_mascara : _mascara})
	}
}
