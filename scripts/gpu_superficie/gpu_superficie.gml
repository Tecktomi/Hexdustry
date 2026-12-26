function gpu_superficie(w, h, _clave){
	with control{
		var s = gpu_gen_superficies[$ _clave]
		if is_undefined(s) or not surface_exists(s){
			s = surface_create(w, h)
			gpu_gen_superficies[$ _clave] = s
		}
		else if surface_get_width(s) != w or surface_get_height(s) != h
			surface_resize(s, w, h)
		return s
	}
}