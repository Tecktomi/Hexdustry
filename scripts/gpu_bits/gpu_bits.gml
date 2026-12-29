function gpu_bits(w, h, _brandom, _clave){
	var _ph = ceil(ceil(w * h / 24) / GPU_BITS_ANCHO), _buf = gpu_buffer(4 * GPU_BITS_ANCHO * _ph, _clave), _empaque = gpu_superficie(GPU_BITS_ANCHO, _ph, _clave), _salida = gpu_superficie(w, h, _clave + "_bits"), a = 0, b = 0, v = 0, k = 0
	buffer_seek(_buf, buffer_seek_start, 0)
	for(a = 0; a < w; a++)
		for(b = 0; b < h; b++){
			if (_brandom ? brandom() : irandom(1))
				v |= 1 << k
			if ++k = 24{
				buffer_write(_buf, buffer_u32, v | 0xFF000000)
				v = 0
				k = 0
			}
		}
	if k > 0
		buffer_write(_buf, buffer_u32, v | 0xFF000000)
	draw_flush()
	buffer_set_surface(_buf, _empaque, 0)
	gpu_pasada(sh_gen_bits, _empaque, _salida, w, h, {u_ancho : GPU_BITS_ANCHO})
	return _salida
}