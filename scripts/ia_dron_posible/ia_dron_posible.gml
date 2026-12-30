function ia_dron_posible(_dron){
	with control{
		var _nucleo = null_edificio
		if dron_aereo[_dron]
			return true
		if tag_dron_marino[_dron]{
			_nucleo = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
			return not is_infinity(ds_grid_get_min(campo_de_equipo(JUGADOR_IA, true).dis, max(0, _nucleo.a - IA_BARCO_ALCANCE), max(0, _nucleo.b - 2 * IA_BARCO_ALCANCE), min(xsize - 1, _nucleo.a + IA_BARCO_ALCANCE), min(ysize - 1, _nucleo.b + 2 * IA_BARCO_ALCANCE)))
		}
		return terreno_caminable[terreno[# spawn_x, spawn_y]] and not is_infinity(campo_de_equipo(JUGADOR_IA, false).dis[# spawn_x, spawn_y])
	}
}
