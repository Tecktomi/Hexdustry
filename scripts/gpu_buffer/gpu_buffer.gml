function gpu_buffer(_bytes, _clave){
	with control{
		var _b = gpu_gen_buffers[$ _clave]
		if is_undefined(_b) or buffer_get_size(_b) != _bytes{
			if not is_undefined(_b)
				buffer_delete(_b)
			_b = buffer_create(_bytes, buffer_fixed, 1)
			gpu_gen_buffers[$ _clave] = _b
		}
		return _b
	}
}