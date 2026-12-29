function gpu_bloque(_instrucciones, _desde, _hasta){
	with control{
		var _size = array_length(_instrucciones), _olas = _hasta = _size, i = 0, _ins = array_create(0, 0)
		gpu_push_state()
		gpu_set_blendenable(false)
		gpu_set_tex_filter(false)
		gpu_set_tex_repeat(false)
		gpu_gen_t0 = gpu_superficie(xsize, ysize, "terreno_a")
		gpu_gen_t1 = gpu_superficie(xsize, ysize, "terreno_b")
		if _desde = _size or _instrucciones[_desde][0] != EDITOR_INSTRUCCION_CLEAR or _instrucciones[_desde][4] != -1
			gpu_subir()
		for(i = _desde; i <= _hasta and i < _size; i++){
			_ins = _instrucciones[i]
			switch _ins[0]{
				case EDITOR_INSTRUCCION_CLEAR:
					if _ins[4] = -1{
						surface_set_target(gpu_gen_t0)
						draw_clear_alpha(make_color_rgb(_ins[1], _ins[1], _ins[1]), 1)
						surface_reset_target()
						ds_grid_clear(ore, -1)
						ds_grid_clear(ore_amount, 0)
					}
					else
						gpu_terreno_pasada(sh_gen_reemplazar, {u_dat1 : _ins[1], u_filtro : _ins[4]})
					break
				case EDITOR_INSTRUCCION_PERLIN:
				case EDITOR_INSTRUCCION_CONTORNO:
					gpu_perlin(_ins, i)
					break
				case EDITOR_INSTRUCCION_BORDES:
					gpu_terreno_pasada(sh_gen_bordes, {u_dat1 : _ins[1], u_dat3 : _ins[3], u_filtro : _ins[4]})
					break
				case EDITOR_INSTRUCCION_RELLENAR:
					gpu_terreno_pasada(sh_gen_rellenar, {u_dat1 : _ins[1], u_dat2 : _ins[2]})
					break
				case EDITOR_INSTRUCCION_MANCHAS:
					gpu_manchas(_ins, i)
					break
				case EDITOR_INSTRUCCION_AUTOMATA:
					gpu_automata(_ins, i)
					break
				case EDITOR_INSTRUCCION_APERTURA:
				case EDITOR_INSTRUCCION_CIERRE:
					gpu_morfologia(_ins, i)
					break
			}
		}
		if _olas
			gpu_olas()
		if _desde < _size
			gpu_bajar(gpu_gen_t0, [terreno])
		gpu_pop_state()
		if _olas
			clear_olas(false)
		return _olas
	}
}