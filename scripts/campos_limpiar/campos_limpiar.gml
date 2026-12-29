function campos_limpiar(){
	with control{
		var i = 0
		for(i = array_length(drones) - 1; i >= 0; i--)
			drones[i].orden = -1
		for(i = array_length(campos) - 1; i >= 0; i--){
			ds_grid_destroy(campos[i].dis)
			ds_grid_destroy(campos[i].lab)
		}
		array_resize(campos, 0)
		campo_descartar()
		campo_equipo = array_create(EQUIPOS, -1)
		campo_equipo_agua = array_create(EQUIPOS, -1)
		for(i = 0; i < 2; i++)
			if escape_grillas[i] != -1{
				ds_grid_destroy(escape_grillas[i])
				escape_grillas[i] = -1
			}
	}
}