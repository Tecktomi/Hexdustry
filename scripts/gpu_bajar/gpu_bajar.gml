function gpu_bajar(_superficie, _grillas){
	with control{
		var n = array_length(_grillas), _g0 = _grillas[0], _g1 = _grillas[n - 1], i = 0, k = 0, v = 0, a = 0, b = 0, o = 0, _buf = 0, _sup = 0, _cab = "", _hex = "0123456789ABCDEF"
		if gpu_gen_metodo = GPU_METODO_HEX{
			_buf = gpu_buffer(24 * xsize * ysize + 1, "hex_bajada")
			_sup = gpu_superficie(6 * ysize, xsize, "hex")
			_cab = "5B020000"
			for(i = 0; i < 2; i++){
				v = i = 0 ? xsize : ysize
				for(k = 0; k < 4; k++)
					_cab += string_char_at(_hex, ((v >> (8 * k + 4)) & 15) + 1) + string_char_at(_hex, ((v >> (8 * k)) & 15) + 1)
			}
			for(i = 0; i < n; i++){
				gpu_pasada(sh_gen_codificar, _superficie, _sup, 6 * ysize, xsize, {u_canal : i})
				draw_flush()
				buffer_get_surface(_buf, _sup, 0)
				buffer_seek(_buf, buffer_seek_start, 0)
				ds_grid_read(_grillas[i], _cab + buffer_read(_buf, buffer_string))
			}
		}
		else{
			_buf = gpu_buffer(4 * xsize * ysize, "bajada")
			draw_flush()
			buffer_get_surface(_buf, _superficie, 0)
			for(b = 0; b < ysize; b++)
				for(a = 0; a < xsize; a++){
					o = 4 * (b * xsize + a)
					_g0[# a, b] = buffer_peek(_buf, o, buffer_u8)
					if n > 1
						_g1[# a, b] = buffer_peek(_buf, o + 1, buffer_u8)
				}
		}
	}
}