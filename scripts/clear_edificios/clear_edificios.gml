function clear_edificios(){
	with control{
		array_resize(edificios_pendientes, 0)
		array_resize(edificios_fuego, 0)
		var a, b, c
		for(a = 0; a < EQUIPOS; a++)
			array_resize(repair_array[a], 0)
		campos_limpiar()
		array_resize(edificios_totales, 0)
		for(a = 0; a < EQUIPOS; a++){
			array_resize(puerto_carga_array[a], 0)
			array_resize(edificios_jugador[a], 0)
			array_resize(drones_jugador[a], 0)
			nucleos[a] = null_edificio
			for(b = 0; b < edificio_max; b++)
				array_resize(edificios_jugador_index[a, b], 0)
			for(b = 0; b < dron_max; b++)
				array_resize(drones_jugador_index[a, b], 0)
		}
		array_resize(drones, 0)
		array_resize(drones_aereos, 0)
		array_resize(drones_no_aereos, 0)
		for(a = ds_grid_width(celda_dron) - 1; a >= 0; a--)
			for(b = ds_grid_height(celda_dron) - 1; b >= 0; b--)
				array_resize(celda_dron[# a, b], 0)
		for(a = 0; a < chunk_xsize; a++)
			for(b = 0; b < chunk_ysize; b++){
				array_resize(chunk_edificios[# a, b], 0)
				array_resize(chunk_edificios_estatico[# a, b], 0)
				array_resize(chunk_edificios_dinamico[# a, b], 0)
				array_resize(chunk_edificios_draw[# a, b], 0)
				if chunk_edificios_background[# a, b] != null_surface and surface_exists(chunk_edificios_background[# a, b])
					surface_free(chunk_edificios_background[# a, b])
				if background[# a, b] != null_surface and surface_exists(background[# a, b])
					surface_free(background[# a, b])
				array_resize(chunk_dron[# a, b], 0)
				for(c = 0; c < EQUIPOS; c++){
					array_resize(chunk_edificios_jugador[c][# a, b], 0)
					array_resize(chunk_dron_jugador[c][# a, b], 0)
				}
			}
		array_resize(edificios, 0)
		array_resize(edificios_cargando, 0)
		array_resize(edificios_salida_drones, 0)
		array_resize(municiones, 0)
		array_resize(selected_drones, 0)
		for(a = array_length(edificios_index[id_pantalla]) - 1; a >= 0; a--)
			surface_free(edificios_index[id_pantalla, a].imagen)
		for(a = 0; a < edificio_max; a++){
			array_resize(edificios_index[a], 0)
			array_resize(edificios_activos[a], 0)
		}
		ds_grid_clear(edificio_bool, false)
		ds_grid_clear(edificio_id, null_edificio)
		array_resize(redes, 0)
		array_resize(flujos, 0)
		array_resize(luces, 0)
		array_resize(cambios, 0)
		ds_grid_clear(chunk_edificios_dirty, true)
		ds_grid_clear(chunk_edificios_background, null_surface)
		ds_grid_clear(background, null_surface)
		ds_grid_clear(background_bool, false)
		dron_counter = 0
	}
}