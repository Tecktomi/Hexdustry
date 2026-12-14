function gpu_superficie(_w, _h, _clave){
	with control{
		var _s = gpu_gen_superficies[$ _clave]
		if is_undefined(_s) or not surface_exists(_s){
			_s = surface_create(_w, _h)
			gpu_gen_superficies[$ _clave] = _s
		}
		else if surface_get_width(_s) != _w or surface_get_height(_s) != _h
			surface_resize(_s, _w, _h)
		return _s
	}
}