function gpu_buffer(_bytes, _clave){
	with control{
		var b = gpu_gen_buffers[$ _clave]
		if is_undefined(b) or buffer_get_size(b) != _bytes{
			if not is_undefined(b)
				buffer_delete(b)
			b = buffer_create(_bytes, buffer_fixed, 1)
			gpu_gen_buffers[$ _clave] = b
		}
		return b
	}
}