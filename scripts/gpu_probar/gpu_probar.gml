function gpu_probar(){
	with control{
		var _xsize = xsize, _ysize = ysize, _seed = seed, _semilla = random_get_seed(), _ref = [ds_grid_create(GPU_PRUEBA_XSIZE, GPU_PRUEBA_YSIZE), ds_grid_create(GPU_PRUEBA_XSIZE, GPU_PRUEBA_YSIZE), ds_grid_create(GPU_PRUEBA_XSIZE, GPU_PRUEBA_YSIZE)], _metodos = os_browser = browser_not_a_browser ? [GPU_METODO_HEX, GPU_METODO_BUCLE] : [GPU_METODO_BUCLE, GPU_METODO_HEX], i, _firma = string_format(GM_build_date, 1, 6), _probada
		gpu_gen_activa = false
		if shaders_are_supported(){
			gpu_gen_activa = true
			var len_gpu_gen_shaders = array_length(gpu_gen_shaders)
			for(i = 0; i < len_gpu_gen_shaders; i++)
				if not shader_is_compiled(gpu_gen_shaders[i])
					gpu_gen_activa = false
		}
		ini_open("settings.ini")
		_probada = ini_read_string("Gpu", "firma", "") = _firma
		if gpu_gen_activa and _probada
			gpu_gen_metodo = ini_read_real("Gpu", "metodo", 0) = GPU_METODO_BUCLE ? GPU_METODO_BUCLE : GPU_METODO_HEX
		ini_close()
		if gpu_gen_activa and not _probada{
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
			var len_metodos = array_length(_metodos)
			for(i = 0; i < len_metodos and not gpu_gen_activa; i++){
				gpu_gen_metodo = _metodos[i]
				generar_mapa(GPU_PRUEBA_SEMILLA, gpu_gen_prueba)
				gpu_gen_activa = grillas_iguales(terreno, _ref[0]) and grillas_iguales(terreno_pared_index, _ref[1]) and grillas_iguales(pared_sombra, _ref[2])
			}
			gpu_gen_forzar = GPU_FORZAR_AUTO
			xsize = _xsize
			ysize = _ysize
			set_grid_size()
			seed = _seed
			random_set_seed(_semilla)
			if gpu_gen_activa{
				save_setting("Gpu", "metodo", gpu_gen_metodo)
				save_setting("Gpu", "firma", _firma, false)
			}
		}
		var len_ref = array_length(_ref)
		for(i = 0; i < len_ref; i++)
			ds_grid_destroy(_ref[i])
	}
}