function add_municion(x = 0, y = 0, hmove = 0, vmove = 0, tipo = municion_tipo_normal, dis = 0, dmg = 0, radio = 50, target = control.null_dron, target_build = control.null_edificio, humo = false, rastreador = false, _jugador = real(jugador), incendiario = false){
	var offset = random(0.3)
	var municion = {
		x : x + offset * hmove,
		y : y + offset * vmove,
		origen_x : x,
		origen_y : y,
		hmove : hmove,
		vmove : vmove,
		tipo : tipo,
		dis : dis,
		dis_max : dis,
		dmg : dmg,
		radio : radio,
		target : target,
		target_build : target_build,
		humo : humo,
		rastreador : rastreador,
		incendiario : incendiario,
		jugador : _jugador
	}
	return municion
}