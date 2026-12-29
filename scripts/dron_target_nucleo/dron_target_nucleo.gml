function dron_target_nucleo(dron = control.null_dron){
	with control{
		var i = 0, edificio = null_edificio, _jugador = dron.jugador, dis = infinity, a = clamp(dron.a, 0, xsize - 1), b = clamp(dron.b, 0, ysize - 1), xx = dron.x, yy = dron.y, c = 0, _campo = null_campo, _clave = 0
		if dron_aereo[dron.index]{
			for(c = 0; c < EQUIPO_LIMIT; c++) if aliados[# _jugador, c]
				for(i = array_length(edificios_jugador_index[c, id_nucleo]) - 1; i >= 0; i--){
					edificio = edificios_jugador_index[c][id_nucleo, i]
					if point_distance(xx, yy, edificio.center_x, edificio.center_y) < dis{
						dis = point_distance(xx, yy, edificio.center_x, edificio.center_y)
						dron.target = edificio
					}
				}
		}
		else{
			_campo = campo_de_equipo(_jugador, tag_dron_marino[dron.index])
			dis = _campo.dis[# a, b]
			if not is_infinity(dis){
				_clave = _campo.lab[# a, b]
				dron.target = edificio_id[# _clave mod xsize, _clave div xsize]
			}
		}
		if is_infinity(dis){
			dron.target = null_edificio
			return false
		}
		campo_soltar(dron.orden)
		dron.orden = -1
		dron.modo = DRON_TARGET
		return true
	}
}