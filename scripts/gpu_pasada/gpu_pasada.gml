function gpu_pasada(_shader, _origen, _destino, _w, _h, _uniformes, _texturas = {}){
	var _nombres = variable_struct_get_names(_uniformes), _i, _v, _u, _s, _tex = surface_get_texture(_origen)
	surface_set_target(_destino)
	shader_set(_shader)
	shader_set_uniform_f(shader_get_uniform(_shader, "u_dims"), _w, _h)
	shader_set_uniform_f(shader_get_uniform(_shader, "u_texel"), texture_get_texel_width(_tex), texture_get_texel_height(_tex))
	for(_i = 0; _i < array_length(_nombres); _i++){
		_v = _uniformes[$ _nombres[_i]]
		_u = shader_get_uniform(_shader, _nombres[_i])
		if _u < 0
			continue
		if is_array(_v)
			shader_set_uniform_f(_u, _v[0], _v[1])
		else
			shader_set_uniform_f(_u, _v)
	}
	_nombres = variable_struct_get_names(_texturas)
	for(_i = 0; _i < array_length(_nombres); _i++){
		_tex = surface_get_texture(_texturas[$ _nombres[_i]])
		_s = shader_get_sampler_index(_shader, _nombres[_i])
		texture_set_stage(_s, _tex)
		gpu_set_tex_filter_ext(_s, false)
		gpu_set_tex_repeat_ext(_s, false)
		_u = shader_get_uniform(_shader, "u_texel_" + string_delete(_nombres[_i], 1, 2))
		if _u >= 0
			shader_set_uniform_f(_u, texture_get_texel_width(_tex), texture_get_texel_height(_tex))
	}
	draw_surface_stretched(_origen, 0, 0, _w, _h)
	shader_reset()
	surface_reset_target()
}