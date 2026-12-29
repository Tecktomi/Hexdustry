function gpu_pasada(_shader, _origen, _destino, w, h, _uniformes, _texturas = {}){
	var _nombres = variable_struct_get_names(_uniformes), i = 0, v = array_create(0, 0), u = 0, s = 0, _tex = surface_get_texture(_origen)
	var len = 0
	surface_set_target(_destino)
	shader_set(_shader)
	shader_set_uniform_f(shader_get_uniform(_shader, "u_dims"), w, h)
	shader_set_uniform_f(shader_get_uniform(_shader, "u_texel"), texture_get_texel_width(_tex), texture_get_texel_height(_tex))
	len = array_length(_nombres)
	for(i = 0; i < len; i++){
		v = _uniformes[$ _nombres[i]]
		u = shader_get_uniform(_shader, _nombres[i])
		if u < 0
			continue
		if is_array(v)
			shader_set_uniform_f(u, v[0], v[1])
		else
			shader_set_uniform_f(u, v)
	}
	_nombres = variable_struct_get_names(_texturas)
	len = array_length(_nombres)
	for(i = 0; i < len; i++){
		_tex = surface_get_texture(_texturas[$ _nombres[i]])
		s = shader_get_sampler_index(_shader, _nombres[i])
		texture_set_stage(s, _tex)
		gpu_set_tex_filter_ext(s, false)
		gpu_set_tex_repeat_ext(s, false)
		u = shader_get_uniform(_shader, "u_texel_" + string_delete(_nombres[i], 1, 2))
		if u >= 0
			shader_set_uniform_f(u, texture_get_texel_width(_tex), texture_get_texel_height(_tex))
	}
	draw_surface_stretched(_origen, 0, 0, w, h)
	shader_reset()
	surface_reset_target()
}