function scr_laser(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var target_x = 0, target_y = 0, dmg = 0, temp_vel = 0, dron = null_dron, enemigo_edificio = null_edificio
		if ((timer mod 10) = (edificio.a mod 10) and edificio.target = null_dron and edificio.target_edificio = null_edificio) or edificio.target.vida <= 0 or (edificio.target_edificio != null_edificio and edificio.target_edificio.vida <= 0){
			if edificio.target != null_dron
				array_disorder_remove(edificio.target.torres, edificio, ptre_torre_dron)
			edificio.target = null_dron
			if edificio.target_edificio != null_edificio
				array_disorder_remove(edificio.target_edificio.torres, edificio, ptre_torre_edificio)
			edificio.target_edificio = null_edificio
			turret_target(edificio)
		}
		dron = edificio.target
		enemigo_edificio = edificio.target_edificio
		if dron != null_dron{
			target_x = dron.x
			target_y = dron.y
		}
		else if enemigo_edificio != null_edificio{
			target_x = enemigo_edificio.center_x
			target_y = enemigo_edificio.center_y
		}
		if (dron != null_dron or enemigo_edificio != null_edificio) and point_distance(edificio.center_x, edificio.center_y, target_x, target_y) < edificio_alcance[edificio.index] * clima_vision{
			edificio.select = radtodeg(-arctan2(edificio.center_x - target_x, target_y - edificio.center_y)) - 90
			change_energia(edificio_energia_consumo[index], edificio)
			edificio_encender(edificio,,, false)
			edificio.mode = true
			dmg = red_power * edificio.fuel
			temp_vel = 75 - 25 * edificio.modulo
			edificio.fuel = ((temp_vel - 1) * edificio.fuel + 8) / temp_vel
			draw_set_alpha(dmg / 8)
			draw_set_color(ui_boton_rojo)
			draw_line_off(edificio.center_x, edificio.center_y, target_x, target_y)
			draw_set_alpha(1)
			if dmg > 6 and dron != null_dron
				aplicar_efecto(1, 60, dron)
			if (dron != null_dron and herir_dron(dmg, dron)) or (enemigo_edificio != null_edificio and herir_edificio(dmg, enemigo_edificio)){
				edificio_encender(edificio, false,, false)
				edificio.fuel = 0
				if edificio.target != null_dron
					array_disorder_remove(edificio.target.torres, edificio, ptre_torre_dron)
				edificio.target = null_dron
				if edificio.target_edificio != null_edificio
					array_disorder_remove(edificio.target_edificio.torres, edificio, ptre_torre_edificio)
				edificio.target_edificio = null_edificio
				turret_target(edificio)
			}
		}
		else{
			edificio_encender(edificio, false,, false)
			if edificio.target != null_dron
				array_disorder_remove(edificio.target.torres, edificio, ptre_torre_dron)
			edificio.target = null_dron
			if edificio.target_edificio != null_edificio
				array_disorder_remove(edificio.target_edificio.torres, edificio, ptre_torre_edificio)
			edificio.target_edificio = null_edificio
			edificio.fuel = 0
		}
	}
}