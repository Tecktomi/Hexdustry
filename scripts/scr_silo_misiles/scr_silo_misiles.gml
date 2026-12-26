function scr_silo_misiles(edificio = control.null_edificio){
	with control{
		if edificio.select = -1
			exit
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var flujo = edificio.flujo, flujo_power = flujo.eficiencia
		var tiempo_max = edificio.array_real[1], a, dir
		if not edificio.mode{
			//Cargar materiales y energía
			if edificio.proceso < tiempo_max{
				var flag = true
				var len_misiles_precio_id = array_length(misiles_precio_id[edificio.select])
				for(a = 0; a < len_misiles_precio_id; a++)
					if edificio.carga[misiles_precio_id[edificio.select, a]] < misiles_precio_num[edificio.select, a]{
						flag = false
						break
					}
				if flag{
					change_energia(edificio_energia_consumo[index], edificio)
					edificio.proceso += red_power
				}
				else
					change_energia(0, edificio)
			}
			else
				change_energia(0, edificio)
			//Cargar combustible
			if edificio.array_real[0] <= 0
				change_flujo(0, edificio)
			else{
				change_flujo(edificio_flujo_consumo[index], edificio)
				if edificio.flujo.liquido = idl_petroleo
					edificio.array_real[0] -= 4 * flujo_power
			}
			//Terminar misil
			if (edificio.proceso >= tiempo_max and edificio.array_real[0] <= 0) or accion_activa[accion_misil]{
				accion_activa[accion_misil] = false
				edificio.mode = true
				change_energia(0, edificio)
				change_flujo(0, edificio)
			}
		}
		if edificio.mode{
			//Misil de Crucero
			if edificio.select = 0 and edificio.array_real[2] != -1{
				if --edificio.fuel > 160
					for(a = 0; a < 2; a++){
						dir = sim_random_range(a * pi, (a + 1) * pi)
						array_push(humos, add_humo(edificio.center_x, edificio.center_y, edificio.a, edificio.b, cos(dir), sin(dir), sim_irandom_range(120, 180)))
					}
				if edificio.fuel = 0{
					explosion(edificio.array_real[2] + random_range(-10, 10), edificio.array_real[3] + random_range(-10, 10),,,,, edificio.jugador)
					clear_silo_de_misiles(edificio)
				}
				draw_circle_off(edificio.array_real[2], edificio.array_real[3], edificio.fuel, true)
			}
			//Misil de Racimo
			else if edificio.select = 1 and edificio.array_real[2] != -1{
				if --edificio.fuel > 140
					for(a = 0; a < 2; a++){
						dir = sim_random_range(a * pi, (a + 1) * pi)
						array_push(humos, add_humo(edificio.center_x, edificio.center_y, edificio.a, edificio.b, cos(dir), sin(dir), sim_irandom_range(120, 180)))
					}
				if edificio.fuel < 50 and edificio.fuel mod 10 = 0{
					explosion(edificio.array_real[2] + random_range(-50, 50), edificio.array_real[3] + random_range(-50, 50),,,,, edificio.jugador)
					if edificio.fuel = 0
						clear_silo_de_misiles(edificio)
				}
				draw_circle_off(edificio.array_real[2], edificio.array_real[3], edificio.fuel, true)
			}
			//Misil Nuclear
			else if edificio.select = 2{
				if edificio.fuel = 0{
					audio_play_sound(snd_rocket, 0, false)
					edificio.fuel = 450
					win = aliados[# edificio.jugador, jugador] ? 2 : 1
					mision_camara_step = 60
					mision_actual = 0
					if array_length(misiones) = 0
						array_resize(misiones, 1)
					misiones[0] = def_mision(,,,,,,,,,,, edificio.center_x, edificio.center_y)
					mision = misiones[0]
					mision_camera_x_start = camx
					mision_camera_y_start = camy
				}
				else{
					if --edificio.fuel > 300
						for(a = 0; a < 2; a++){
							dir = sim_random_range(a * pi, (a + 1) * pi)
							array_push(humos, add_humo(edificio.center_x, edificio.center_y, edificio.a, edificio.b, cos(dir), sin(dir), sim_irandom_range(120, 180)))
						}
					if edificio.fuel = 0{
						nuclear_x = -1
						nuclear_y = -1
						nuclear_step = 300
						audio_play_sound(snd_nuclear_explosion, 0, false)
						clear_silo_de_misiles(edificio)
					}
				}
			}
		}
	}
}