function campos_limpiar(){
	with control{
		var _i
		for(_i = array_length(drones) - 1; _i >= 0; _i--)
			drones[_i].orden = -1
		for(_i = array_length(campos) - 1; _i >= 0; _i--){
			ds_grid_destroy(campos[_i].dis)
			ds_grid_destroy(campos[_i].lab)
		}
		array_resize(campos, 0)
		campo_descartar()
		campo_equipo = array_create(EQUIPOS, -1)
		campo_equipo_agua = array_create(EQUIPOS, -1)
		for(_i = 0; _i < 2; _i++)
			if escape_grillas[_i] != -1{
				ds_grid_destroy(escape_grillas[_i])
				escape_grillas[_i] = -1
			}
	}
}