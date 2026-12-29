function gpu_subir(){
	with control{
		var a = 0, b = 0, e = 0, v = 0, _buf = 0, _sup = 0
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
			for(b = 0; b < ysize; b++){
				a = 0
				while a < xsize{
					v = terreno[# a, b]
					e = a + 1
					while e < xsize and terreno[# e, b] = v
						e++
					buffer_fill(_buf, 4 * (b * xsize + a), buffer_u32, v | (v << 8) | (v << 16) | 0xFF000000, 4 * (e - a))
					a = e
				}
			}
			draw_flush()
			buffer_set_surface(_buf, gpu_gen_t0, 0)
		}
	}
}