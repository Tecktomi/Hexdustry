function herir_dron(dmg, dron = control.null_dron){
	with control{
		var _aereo = dron_aereo[dron.index], _avance = 0
		jugador_conteo[# dron.jugador, CONTEO_DMG] += min(dron.vida, dmg)
		dron.vida -= dmg
		if dron.vida <= 0{
			if _aereo or tag_dron_marino[dron.index]{
				_avance = point_distance(0, 0, dron.mov_x, dron.mov_y)
				array_push(caidas, {
					x : dron.x,
					y : dron.y,
					vel : _aereo ? max(_avance, dron_vel[dron.index]) : HUNDIMIENTO_VELOCIDAD * dron_vel[dron.index],
					rumbo : (_avance > 0) ? point_direction(0, 0, dron.mov_x, dron.mov_y) : dron.dir,
					dir : dron.dir,
					giro : (dron.dron_counter mod 2 = 0) ? 1 : -1,
					index : dron.index,
					jugador : dron.jugador,
					time : _aereo ? CAIDA_TIEMPO : HUNDIMIENTO_TIEMPO
				})
			}
			delete_dron(dron)
			return true
		}
		return false
	}
}