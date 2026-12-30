function set_grid_size(limpiar = true){
	with control{
		var a = 0, b = 0, c = 0, aplus = 0
		if limpiar
			clear_edificios()
		chunk_xsize = ceil(xsize / CHUNK_WIDTH)
		chunk_ysize = ceil(ysize / CHUNK_HEIGHT)
		xsizeplus = xsize + 1
		ysizeplus = ysize + 1
		ds_grid_resize(blueprint_grid, xsize, ysize)
		ds_grid_clear(blueprint_grid, false)
		ds_grid_resize(edificio_bool, xsize, ysize)
		ds_grid_clear(edificio_bool, false)
		ds_grid_resize(edificio_id, xsize, ysize)
		ds_grid_clear(edificio_id, null_edificio)
		ds_grid_resize(ore, xsize, ysize)
		ds_grid_clear(ore, -1)
		ds_grid_resize(ore_amount, xsize, ysize)
		ds_grid_clear(ore_amount, 0)
		ds_grid_resize(terreno, xsize, ysize)
		ds_grid_clear(terreno, 1)
		ds_grid_resize(ore_random, xsize, ysize)
		ds_grid_resize(pre_abtoxy, xsize + 2, ysize + 2)
		ds_grid_resize(pre_abtox, xsize + 2, ysize + 2)
		ds_grid_resize(pre_abtoy, xsize + 2, ysize + 2)
		for(a = 0; a < xsize; a++){
			aplus = a + 1
			pre_abtoxy[# a, 0] = [a * 48 + 40, 0]
			pre_abtoxy[# a, ysizeplus] = [a * 48 + 40, (ysize + 2) * 14]
			pre_abtox[# a, 0] = (a + 0.5) * 48 + 16
			pre_abtox[# a, ysizeplus] = (a + 0.5) * 48 + 16
			pre_abtoy[# a, ysizeplus] = (ysize + 2) * 14
			for(b = 0; b < ysize; b++){
				pre_abtoxy[# aplus, b + 1] = [(a + (b & 1) / 2) * 48 + 16, (b + 1) * 14]
				pre_abtox[# aplus, b + 1] = (a + (b & 1) / 2) * 48 + 16
				pre_abtoy[# aplus, b + 1] = (b + 1) * 14
				ore_random[# a, b] = random(1)
			}
		}
		for(b = 0; b < ysize; b++){
			pre_abtoxy[# 0, b] = [((b & 1) / 2) * 48 + 16, (b + 1) * 14]
			pre_abtoxy[# xsizeplus, b] = [(xsizeplus + (b & 1) / 2) * 48 + 16, (b + 1) * 14]
			pre_abtox[# 0, b] = ((b & 1) / 2) * 48 + 16
			pre_abtox[# xsizeplus, b] = (xsizeplus + (b & 1) / 2) * 48 + 16
			pre_abtoy[# 0, b] = (b + 1) * 14
			pre_abtoy[# xsizeplus, b] = (b + 1) * 14
		}
		ds_grid_resize(terreno_pared_index, xsize, ysize)
		ds_grid_clear(terreno_pared_index, 0)
		ds_grid_resize(background_bool, chunk_xsize, chunk_ysize)
		ds_grid_clear(background_bool, false)
		ds_grid_resize(usable_grid_bool, xsize, ysize)
		ds_grid_clear(usable_grid_bool, false)
		ds_grid_resize(usable_grid_real, xsize, ysize)
		ds_grid_clear(usable_grid_real, 0)
		ds_grid_resize(campo_marca, xsize, ysize)
		ds_grid_clear(campo_marca, 0)
		campo_stamp = 0
		ds_grid_resize(beta_grid, xsize, ysize)
		ds_grid_clear(beta_grid, null_beta)
		ds_grid_resize(pared_sombra, xsize, ysize)
		ds_grid_clear(pared_sombra, 0)
		ds_grid_resize(background, chunk_xsize, chunk_ysize)
		ds_grid_clear(background, null_surface)
		ds_grid_resize(chunk_edificios_background, chunk_xsize, chunk_ysize)
		ds_grid_clear(chunk_edificios_background, null_surface)
		ds_grid_resize(chunk_dron, chunk_xsize, chunk_ysize)
		ds_grid_resize(celda_dron, xsize, ysize div 2 + 1)
		for(a = 0; a < xsize; a++)
			for(b = 0; b <= ysize div 2; b++)
				celda_dron[# a, b] = array_create(0, null_dron)
		ds_grid_resize(chunk_edificios, chunk_xsize, chunk_ysize)
		for(c = 0; c < EQUIPOS; c++){
			ds_grid_resize(chunk_edificios_jugador[c], chunk_xsize, chunk_ysize)
			ds_grid_resize(chunk_dron_jugador[c], chunk_xsize, chunk_ysize)
		}
		ds_grid_resize(chunk_edificios_estatico, chunk_xsize, chunk_ysize)
		ds_grid_resize(chunk_edificios_dinamico, chunk_xsize, chunk_ysize)
		ds_grid_resize(chunk_edificios_draw, chunk_xsize, chunk_ysize)
		ds_grid_resize(chunk_edificios_dirty, chunk_xsize, chunk_ysize)
		ds_grid_clear(chunk_edificios_dirty, true)
		ds_grid_resize(chunk_explosion, chunk_xsize, chunk_ysize)
		ds_grid_resize(chunk_last_load, chunk_xsize, chunk_ysize)
		ds_grid_clear(chunk_last_load, 0)
		for(a = 0; a < chunk_xsize; a++)
			for(b = 0; b < chunk_ysize; b++){
				chunk_dron[# a, b] = array_create(0, null_dron)
				chunk_edificios[# a, b] = array_create(0, null_edificio)
				for(c = 0; c < EQUIPOS; c++){
					chunk_edificios_jugador[c][# a, b] = array_create(0, null_edificio)
					chunk_dron_jugador[c][# a, b] = array_create(0, null_dron)
				}
				chunk_edificios_estatico[# a, b] = array_create(0, null_edificio)
				chunk_edificios_dinamico[# a, b] = array_create(0, null_edificio)
				chunk_edificios_draw[# a, b] = array_create(0, null_edificio)
				chunk_explosion[# a, b] = array_create(0, null_explosion_mark)
			}
		ds_grid_resize(tile_animado_chunk, chunk_xsize, chunk_ysize)
		ds_grid_clear(tile_animado_chunk, 0)
		ds_grid_resize(ia_grid_real, xsize, ysize)
		ds_grid_clear(ia_grid_real, infinity)
		ds_grid_resize(ia_suelo, xsize, ysize)
		ds_grid_clear(ia_suelo, 0)
		ds_grid_resize(ia_bloqueo, xsize, ysize)
		ds_grid_clear(ia_bloqueo, 0)
		ds_grid_resize(ia_visitas, xsize, ysize)
		ds_grid_clear(ia_visitas, 0)
		ds_grid_resize(ia_grid_camino, xsize, ysize)
		ds_grid_clear(ia_grid_camino, 0)
		ds_grid_resize(ia_pasos, xsize, ysize)
		ds_grid_resize(ia_isla, xsize, ysize)
		ia_borrar_pasos()
		ds_grid_resize(ia_reservado, xsize, ysize)
		ds_grid_clear(ia_reservado, false)
		ds_grid_resize(ia_calle, xsize, ysize)
		ds_grid_clear(ia_calle, false)
		ds_grid_resize(ia_grid_petroleo, xsize, ysize)
		ds_grid_clear(ia_grid_petroleo, infinity)
		ds_grid_resize(ia_grid_agua, xsize, ysize)
		ds_grid_clear(ia_grid_agua, infinity)
		ds_grid_resize(ia_grid_dulce, xsize, ysize)
		ds_grid_clear(ia_grid_dulce, infinity)
		ds_grid_resize(ia_grid_salada, xsize, ysize)
		ds_grid_clear(ia_grid_salada, infinity)
		ds_grid_resize(ia_grid_acido, xsize, ysize)
		ds_grid_clear(ia_grid_acido, infinity)
		ds_grid_resize(ia_chunk_rss, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_chunk_rss, 0)
		ds_grid_resize(ia_chunk_tipo, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_chunk_tipo, -1)
		ds_grid_resize(ia_chunk_extrae, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_chunk_extrae, 0)
		ds_grid_resize(ia_chunk_vecinos, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_chunk_vecinos, 0)
		ds_grid_resize(ia_puntos_industria, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_puntos_industria, 0)
		ds_grid_resize(ia_puntos_extraccion, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_puntos_extraccion, 0)
		ds_grid_resize(ia_chunk_municion, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_chunk_municion, 0)
		ds_grid_resize(ia_grid_municion, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_grid_municion, 0)
		ds_grid_resize(ia_eje_cruce, xsize, ysize)
		ds_grid_clear(ia_eje_cruce, IA_EJE_PENDIENTE)
		ds_grid_resize(ia_eje_plan, xsize, ysize)
		ds_grid_clear(ia_eje_plan, -1)
		ds_grid_resize(ia_grid_yacimiento, xsize, ysize)
		ds_grid_clear(ia_grid_yacimiento, false)
		ds_grid_resize(ia_grid_borde, xsize, ysize)
		ds_grid_clear(ia_grid_borde, 0)
		ds_grid_resize(ia_grid_contorno, xsize, ysize)
		ds_grid_clear(ia_grid_contorno, 0)
		ds_grid_resize(ia_ruta_distancia, xsize, ysize)
		ds_grid_resize(ia_tiles_central, xsize, ysize)
		ds_grid_resize(ia_tiles_alta, xsize, ysize)
		ds_grid_resize(ia_ruta_cerrado, xsize, ysize)
		ds_grid_resize(ia_grid_tomas, xsize, ysize)
		ds_grid_clear(ia_grid_tomas, 0)
		ds_grid_resize(ia_grid_linea, xsize, ysize)
		ds_grid_clear(ia_grid_linea, 0)
		ds_grid_resize(ia_grid_sitio, xsize, ysize)
		ds_grid_clear(ia_grid_sitio, 0)
		ds_grid_resize(ia_mezclable, xsize, ysize)
		ds_grid_clear(ia_mezclable, 0)
		ds_grid_resize(ia_chunk_construidos, chunk_xsize, chunk_ysize)
		ds_grid_clear(ia_chunk_construidos, false)
		ds_grid_resize(ia_chunk_defensa, chunk_xsize, chunk_ysize)
	}
}
