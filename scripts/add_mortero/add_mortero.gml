function add_mortero(x, y, vel, dmg, radio, target = control.null_dron, target_build = control.null_edificio, humo = false, dispersion = 0, _jugador = real(jugador), incendiario = false){
	with control{
		var _x = 0, _y = 0, _pasos = 0, municion = null_municion
		if target != null_dron{
			_x = target.x
			_y = target.y
			repeat(2){
				_pasos = max(1, ceil(point_distance(x, y, _x, _y) / vel))
				_x = target.x + _pasos * target.mov_x
				_y = target.y + _pasos * target.mov_y
			}
		}
		else{
			_x = target_build.center_x
			_y = target_build.center_y
		}
		if dispersion > 0{
			_x += random_range(-dispersion, dispersion)
			_y += random_range(-dispersion, dispersion)
		}
		_pasos = max(1, ceil(point_distance(x, y, _x, _y) / vel))
		municion = add_municion(x, y, (_x - x) / _pasos, (_y - y) / _pasos, municion_tipo_mortero, _pasos, dmg, radio, target, target_build, humo,, _jugador, incendiario)
		municion.x = x
		municion.y = y
		return municion
	}
}