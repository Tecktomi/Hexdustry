function gpu_bajar(_superficie, _grillas){
	with control{
		var _n = array_length(_grillas), _g0 = _grillas[0], _g1 = _grillas[_n - 1], _i, _k, _v, _a, _b, _o, _buf, _sup, _cab, _hex = "0123456789ABCDEF"
		if gpu_gen_metodo = GPU_METODO_HEX{
			_buf = gpu_buffer(24 * xsize * ysize + 1, "hex_bajada")
			_sup = gpu_superficie(6 * ysize, xsize, "hex")
			_cab = "5B020000"
			for(_i = 0; _i < 2; _i++){
				_v = _i = 0 ? xsize : ysize
				for(_k = 0; _k < 4; _k++)
					_cab += string_char_at(_hex, ((_v >> (8 * _k + 4)) & 15) + 1) + string_char_at(_hex, ((_v >> (8 * _k)) & 15) + 1)
			}
			for(_i = 0; _i < _n; _i++){
				gpu_pasada(sh_gen_codificar, _superficie, _sup, 6 * ysize, xsize, {u_canal : _i})
				draw_flush()
				buffer_get_surface(_buf, _sup, 0)
				buffer_seek(_buf, buffer_seek_start, 0)
				ds_grid_read(_grillas[_i], _cab + buffer_read(_buf, buffer_string))
			}
		}
		else{
			_buf = gpu_buffer(4 * xsize * ysize, "bajada")
			draw_flush()
			buffer_get_surface(_buf, _superficie, 0)
			for(_b = 0; _b < ysize; _b++)
				for(_a = 0; _a < xsize; _a++){
					_o = 4 * (_b * xsize + _a)
					_g0[# _a, _b] = buffer_peek(_buf, _o, buffer_u8)
					if _n > 1
						_g1[# _a, _b] = buffer_peek(_buf, _o + 1, buffer_u8)
				}
		}
	}
}