function dron_move(dron = control.null_dron, a = 0, b = 0, terrestre = true){
	with control{
		var _campo = dron.orden
		if not is_struct(_campo){
			_campo = campo_orden(dron.jugador, not terrestre, dron.move_a, dron.move_b)
			dron.orden = _campo
		}
		if _campo.dis[# a, b] <= max(1, dron.move_dis)
			return 1
		return dron_seguir_campo(dron, a, b, _campo, dron.move_x, dron.move_y, dron_vel[dron.index])
	}
}