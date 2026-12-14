function gpu_bits(_w, _h, _brandom, _clave){
	var _ph = ceil(ceil(_w * _h / 24) / GPU_BITS_ANCHO), _buf = gpu_buffer(4 * GPU_BITS_ANCHO * _ph, _clave), _empaque = gpu_superficie(GPU_BITS_ANCHO, _ph, _clave), _salida = gpu_superficie(_w, _h, _clave + "_bits"), _a, _b, _v = 0, _k = 0
	buffer_seek(_buf, buffer_seek_start, 0)
	for(_a = 0; _a < _w; _a++)
		for(_b = 0; _b < _h; _b++){
			if (_brandom ? brandom() : irandom(1))
				_v |= 1 << _k
			if ++_k = 24{
				buffer_write(_buf, buffer_u32, _v | 0xFF000000)
				_v = 0
				_k = 0
			}
		}
	if _k > 0
		buffer_write(_buf, buffer_u32, _v | 0xFF000000)
	draw_flush()
	buffer_set_surface(_buf, _empaque, 0)
	gpu_pasada(sh_gen_bits, _empaque, _salida, _w, _h, {u_ancho : GPU_BITS_ANCHO})
	return _salida
}