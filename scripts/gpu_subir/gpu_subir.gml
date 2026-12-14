function gpu_subir(){
	with control{
		var _a, _b, _e, _v, _buf, _sup
		if gpu_gen_metodo = GPU_METODO_HEX{
			_buf = gpu_buffer(24 * (xsize * ysize + 1) + 1, "hex_subida")
			_sup = gpu_superficie(6 * ysize, xsize, "hex")
			buffer_seek(_buf, buffer_seek_start, 0)
			buffer_write(_buf, buffer_string, ds_grid_write(terreno))
			draw_flush()
			buffer_set_surface(_buf, _sup, 24)
			gpu_pasada(sh_gen_decodificar, _sup, gpu_gen_t0, xsize, ysize, {})
		}
		else{
			_buf = gpu_buffer(4 * xsize * ysize, "terreno")
			for(_b = 0; _b < ysize; _b++){
				_a = 0
				while _a < xsize{
					_v = terreno[# _a, _b]
					_e = _a + 1
					while _e < xsize and terreno[# _e, _b] = _v
						_e++
					buffer_fill(_buf, 4 * (_b * xsize + _a), buffer_u32, _v | (_v << 8) | (_v << 16) | 0xFF000000, 4 * (_e - _a))
					_a = _e
				}
			}
			draw_flush()
			buffer_set_surface(_buf, gpu_gen_t0, 0)
		}
	}
}