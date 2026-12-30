function explosion(_x = 0, _y = 0, edificio = control.null_edificio, radio = 120, dmg = 1000, incendiario = false, _jugador = jugador, _target_dron = control.null_dron){
	with control{
		var chunk_x = 0, chunk_y = 0, mina = 0, minb = 0, maxa = 0, maxb = 0, a = 0, b = 0, c = 0, i = 0, dis = 0, flag = false, _marca = true, _ma = 0, _mb = 0, temp_complex = array_create(0, 0)
		var temp_array_edificios = array_create(0, null_edificio), temp_array_dron = array_create(0, null_dron), dron = null_dron
		sound_play(snd_explosion, _x, _y,,, 1)
		array_push(efectos, add_efecto(spr_explosion, 0, _x, _y, 24, 1 / 3))
		temp_complex = xytoab(_x, _y)
		if temp_complex[0] < 0 or temp_complex[1] < 0 or temp_complex[0] >= xsize or temp_complex[1] >= ysize
			exit
		chunk_x = floor(temp_complex[0] / CHUNK_WIDTH)
		chunk_y = floor(temp_complex[1] / CHUNK_HEIGHT)
		mina = max(chunk_x - 1, 0)
		minb = max(chunk_y - 1, 0)
		maxa = min(chunk_x + 1, chunk_xsize - 1)
		maxb = min(chunk_y + 1, chunk_ysize - 1)
		for(i = 0; i <= 4 and _marca; i++){
			dis = (i < 4) ? MARCA_RADIO : 0
			_ma = xytoa(_x + lengthdir_x(dis, 90 * i), _y + lengthdir_y(dis, 90 * i))
			_mb = xytob(_x + lengthdir_x(dis, 90 * i), _y + lengthdir_y(dis, 90 * i))
			if _ma >= 0 and _mb >= 0 and _ma < xsize and _mb < ysize and tag_terreno_liquido[terreno[# _ma, _mb]] >= 0
				_marca = false
		}
		if _marca
			array_push(chunk_explosion[# chunk_x, chunk_y], {x : _x, y : _y, rot : sim_random(360)})
		for(a = mina; a <= maxa; a++)
			for(b = minb; b <= maxb; b++)
				for(c = 0; c < EQUIPO_LIMIT; c++) if _jugador < 0 or aliados[# _jugador, c]{
					//Herir edificios
					temp_array_edificios = ds_grid_get(chunk_edificios_jugador[c], a, b)
					for(i = array_length(temp_array_edificios) - 1; i >= 0; i--){
						edificio = temp_array_edificios[i]
						dis = point_distance(_x, _y, edificio.center_x, edificio.center_y)
						if dis < radio{
							if herir_edificio(dmg / (10 + dis), edificio)
								flag = true
							else if incendiario{
								if edificio.fuego = 0
									array_disorder_push(edificios_fuego, edificio, ptre_fuego)
								edificio.fuego = 300
							}
						}
					}
					//Herir drones
					temp_array_dron = ds_grid_get(chunk_dron_jugador[c], a, b)
					for(i = array_length(temp_array_dron) - 1; i >= 0; i--){
						dron = temp_array_dron[i]
						dis = point_distance(_x, _y, dron.x, dron.y)
						if dis < radio{
							if herir_dron(dmg / (10 + dis), dron) and dron = _target_dron
								flag = true
							else if incendiario
								aplicar_efecto(1, 120, dron)
						}
					}
				}
		return flag
	}
}