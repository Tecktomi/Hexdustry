function draw_dron(dron = control.null_dron, color, _escala = 1, _sombra = DRON_SOMBRA, _alpha = 1){
	var aa = dron.x, bb = dron.y, index = dron.index, i = 0, j = 0, _x = 0, _y = 0, _avance = 0, _dir = 0, _patas = array_create(0, 0)
	if dron_aereo[index]{
		draw_set_alpha(energia_solar / 2)
		draw_set_color(c_black)
		draw_circle_off(aa + _sombra, bb + _sombra, 10 * _escala, false)
		draw_set_alpha(1)
	}
	if index = idd_tanque{
		draw_sprite_off(dron_sprite[index], image_index / 2, aa, bb,,, dron.dir_move)
		draw_sprite_off(dron_sprite_color[index], 0, aa, bb,,, dron.dir)
	}
	else if index = idd_helicoptero{
		draw_sprite_off(dron_sprite[index], image_index / 2, aa, bb, _escala, _escala, dron.dir)
		draw_sprite_off(dron_sprite_color[index], 0, aa, bb, _escala, _escala, image_index * 15, color)
	}
	else if index = idd_titan{
		#region Patas
			_patas = dron.patas
			if array_length(_patas) = 0 or point_distance(aa, bb, _patas[0], _patas[1]) > PATA_LEJOS{
				array_resize(_patas, 0)
				for(i = 0; i < PATA_CANTIDAD; i++){
					_x = aa + lengthdir_x(PATA_REPOSO, dron.dir + 45 + 90 * i)
					_y = bb + lengthdir_y(PATA_REPOSO, dron.dir + 45 + 90 * i)
					array_push(_patas, _x, _y, _x, _y, _x, _y, 1)
				}
			}
			_avance = point_distance(0, 0, dron.mov_x, dron.mov_y)
			if _avance > 0
				_avance = PATA_PASO * PATA_ADELANTO / _avance
			for(i = 0; i < PATA_CANTIDAD; i++){
				j = i * PATA_SIZE
				_x = aa + lengthdir_x(PATA_REPOSO, dron.dir + 45 + 90 * i)
				_y = bb + lengthdir_y(PATA_REPOSO, dron.dir + 45 + 90 * i)
				if _patas[j + 6] >= 1 and _patas[((i + 1) mod PATA_CANTIDAD) * PATA_SIZE + 6] >= 1 and _patas[((i + PATA_CANTIDAD - 1) mod PATA_CANTIDAD) * PATA_SIZE + 6] >= 1 and point_distance(_patas[j], _patas[j + 1], _x, _y) > PATA_PASO{
					_patas[j + 2] = _patas[j]
					_patas[j + 3] = _patas[j + 1]
					_patas[j + 4] = _x + _avance * dron.mov_x
					_patas[j + 5] = _y + _avance * dron.mov_y
					_patas[j + 6] = 0
				}
				if _patas[j + 6] < 1{
					_patas[j + 6] += PATA_VELOCIDAD
					_patas[j] = lerp(_patas[j + 2], _patas[j + 4], _patas[j + 6])
					_patas[j + 1] = lerp(_patas[j + 3], _patas[j + 5], _patas[j + 6])
				}
				_dir = point_direction(aa, bb, _patas[j], _patas[j + 1])
				_x = min(point_distance(aa, bb, _patas[j], _patas[j + 1]) - PATA_LARGO, PATA_HOLGURA)
				draw_sprite_off(dron_sprite_color[index], 0, aa + lengthdir_x(_x, _dir), bb + lengthdir_y(_x, _dir),,, _dir - 45)
			}
		#endregion
		draw_sprite_off(dron_sprite[index], image_index / 2, aa, bb,,, dron.dir_move)
	}
	else{
		draw_sprite_off(dron_sprite[index], image_index / 2, aa, bb, _escala, _escala, dron.dir,, _alpha)
		draw_sprite_off(dron_sprite_color[index], 0, aa, bb, _escala, _escala, dron.dir, color, _alpha)
	}
}