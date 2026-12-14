function gpu_probar(){
	with control{
		var _xsize = xsize, _ysize = ysize, _seed = seed, _semilla = random_get_seed(), _ref = [ds_grid_create(GPU_PRUEBA_XSIZE, GPU_PRUEBA_YSIZE), ds_grid_create(GPU_PRUEBA_XSIZE, GPU_PRUEBA_YSIZE), ds_grid_create(GPU_PRUEBA_XSIZE, GPU_PRUEBA_YSIZE)], _metodos = os_browser = browser_not_a_browser ? [GPU_METODO_HEX, GPU_METODO_BUCLE] : [GPU_METODO_BUCLE, GPU_METODO_HEX], _i
		gpu_gen_activa = false
		if shaders_are_supported(){
			gpu_gen_activa = true
			for(_i = 0; _i < array_length(gpu_gen_shaders); _i++)
				if not shader_is_compiled(gpu_gen_shaders[_i])
					gpu_gen_activa = false
		}
		if gpu_gen_activa{
			gpu_gen_activa = false
			xsize = GPU_PRUEBA_XSIZE
			ysize = GPU_PRUEBA_YSIZE
			set_grid_size()
			gpu_gen_forzar = GPU_FORZAR_CPU
			generar_mapa(GPU_PRUEBA_SEMILLA, gpu_gen_prueba)
			ds_grid_copy(_ref[0], terreno)
			ds_grid_copy(_ref[1], terreno_pared_index)
			ds_grid_copy(_ref[2], pared_sombra)
			gpu_gen_forzar = GPU_FORZAR_GPU
			for(_i = 0; _i < array_length(_metodos) and not gpu_gen_activa; _i++){
				gpu_gen_metodo = _metodos[_i]
				generar_mapa(GPU_PRUEBA_SEMILLA, gpu_gen_prueba)
				gpu_gen_activa = grillas_iguales(terreno, _ref[0]) and grillas_iguales(terreno_pared_index, _ref[1]) and grillas_iguales(pared_sombra, _ref[2])
			}
			gpu_gen_forzar = GPU_FORZAR_AUTO
			xsize = _xsize
			ysize = _ysize
			set_grid_size()
			seed = _seed
			random_set_seed(_semilla)
		}
		for(_i = 0; _i < array_length(_ref); _i++)
			ds_grid_destroy(_ref[_i])
	}
}