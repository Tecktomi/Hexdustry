function atacar_dron(dron = control.null_dron, edificio = control.null_edificio, target = control.null_dron){
	with control{
		var index = dron.index, _jugador = dron.jugador
		var disparar = false, vel = 25, tipo = municion_tipo_normal, dmg = 0, radio = 50, humo = false, rastreador = false, sonido = false, dispersion = 0
		var _fase = 0, a = 0, b = 0, target_x = 0, target_y = 0, dis = 0
		//Ataque Araña
		if index = idd_arana{
			if dron.step >= dron_step[index]{
				dron.step = 0
				disparar = true
				dmg = 12
				sonido = true
			}
		}
		//Ataque Explosivo
		else if index = idd_kamikaze{
			explosion(dron.x, dron.y, edificio, 150, 2000,, _jugador)
			delete_dron(dron)
			return true
		}
		//Ataque Tanque
		else if index = idd_tanque{
			if dron.step = dron_step[index]{
				dron.step = 0
				disparar = true
				tipo = municion_tipo_misil
				dmg = 30
				radio = 60
			}
		}
		//Ataque Helicoptero
		else if index = idd_helicoptero{
			_fase = dron.step - dron_step[index]
			if _fase = 0 or _fase = 30{
				if dron.step++ = dron_step[index] + 30
					dron.step = 0
				disparar = true
				vel = 10
				tipo = municion_tipo_misil
				dmg = 25
				radio = 70
				humo = true
				rastreador = true
			}
			if dron.step > dron_step[index] + 30
				dron.step = 0
		}
		//Ataque Titán
		else if index = idd_titan{
			_fase = dron.step - dron_step[index]
			if _fase >= 0 and _fase <= 45 and _fase mod 15 = 0{
				if dron.step++ = dron_step[index] + 45
					dron.step = 0
				disparar = true
				vel = MORTERO_VELOCIDAD_TITAN
				tipo = municion_tipo_mortero
				dmg = 100
				humo = true
			}
			if dron.step > dron_step[index] + 45
				dron.step = 0
		}
		//Ataque Bombardero
		else if index = idd_bombardero{
			_fase = dron.step - dron_step[index]
			if _fase >= 0 and _fase <= 75 and _fase mod 15 = 0{
				dron.step++
				explosion(dron.x + random_range(-5, 5), dron.y + random_range(-5, 5), edificio, 100, 500, true, _jugador)
			}
			if dron.step >= dron_step[index] + 75
				dron.step = 0
		}
		//Ataque Barco
		else if index = idd_barco{
			if dron.step = dron_step[index]{
				dron.step = 0
				disparar = true
				vel = 20
				dmg = 20
				sonido = true
			}
		}
		//Ataque Destructor
		else if index = idd_destructor{
			if dron.step <= 80 and dron.step mod 20 = 0{
				disparar = true
				vel = MORTERO_VELOCIDAD
				tipo = municion_tipo_mortero
				dmg = 50
				dispersion = 25
			}
			if dron.step >= dron_step[index]
				dron.step = 0
		}
		if disparar and (target != null_dron or edificio != null_edificio){
			a = dron.x
			b = dron.y
			if tipo = municion_tipo_mortero
				array_push(municiones, add_mortero(a, b, vel, dmg, radio, target, edificio, humo, dispersion, _jugador))
			else{
				if target != null_dron{
					target_x = target.x
					target_y = target.y
				}
				else{
					target_x = edificio.center_x
					target_y = edificio.center_y
				}
				dis = point_distance(a, b, target_x, target_y) + 1
				array_push(municiones, add_municion(a, b, vel * (target_x - a) / dis, vel * (target_y - b) / dis, tipo, dis / vel, dmg, radio, target, edificio, humo, rastreador, _jugador))
			}
			if sonido
				sound_play(snd_disparo, a, b, 0.1,, 1)
			else if dron_tono[index] > 0
				sound_play(snd_rifle, a, b, TONO_VOLUMEN,, dron_tono[index])
		}
		return false
	}
}