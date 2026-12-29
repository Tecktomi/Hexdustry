function mover_dron(dron = control.null_dron, x, y, manual = false){
	with control{
		var index = 0, aa = 0, bb = 0, _orden = 0, dis = 0, edificio = null_edificio
		if (GRABANDO or online) and manual{
			server_mover_dron(x, y, dron)
			if online and not servidor
				exit
		}
		index = dron.index
		aa = xytoa(x, y)
		bb = xytob(x, y)
		_orden = dron.orden
		dron.orden = -1
		if dron.index = idd_mula{
			if edificio_bool[# aa, bb] and edificio_id[# aa, bb].index = id_puerto_de_carga{
				dron.modo = DRON_BUSCAR_INSTRUCCION
				dron.target = edificio_id[# aa, bb]
				dron.temp_target = edificio_id[# aa, bb]
				exit
			}
		}
		else if dron.index = idd_minero{
			if edificio_bool[# aa, bb] and edificio_id[# aa, bb].index = id_almacen{
				dron.modo = DRON_DEJAR_RSS
				dron.target = edificio_id[# aa, bb]
				exit
			}
			else if ore[# aa, bb] != -1{
				dron.modo = DRON_MINAR
				dron.move_x = x
				dron.move_y = y
				exit
			}
		}
		else if tag_drones_de_ataque[index]{
			if edificio_bool[# aa, bb]{
				edificio = edificio_id[# aa, bb]
				if aliados[# edificio.jugador, dron.jugador]{
					x = edificio.center_x
					y = edificio.center_y
					dron.temp_target = edificio
					dron.modo = DRON_ATACAR
					if tag_drones_terrestres[index] or tag_dron_marino[index]{
						dron.move_a = aa
						dron.move_b = bb
						dron.move_dis = 0
						dron.move_x = x
						dron.move_y = y
						dron.orden = campo_orden(dron.jugador, tag_dron_marino[index], aa, bb)
					}
					campo_soltar(_orden)
					exit
				}
			}
		}
		if not (tag_drones_de_ataque[index] or tag_dron_marino[index])
			exit
		dron.modo = DRON_MOVER
		if index = idd_bombardero{
			dron.move_xmove = x
			dron.move_ymove = y
		}
		else if tag_drones_terrestres[index] or tag_dron_marino[index]{
			dron.move_xmove = 0
			dron.move_ymove = 0
			dron.move_a = clamp(aa, 0, xsize - 1)
			dron.move_b = clamp(bb, 0, ysize - 1)
			dron.orden = campo_orden(dron.jugador, tag_dron_marino[index], dron.move_a, dron.move_b)
			campo_soltar(_orden)
			_orden = -1
			dron.move_dis = floor(sqrt(dron.orden.usos / ORDEN_DRONES_POR_CELDA))
		}
		else{
			dis = max(1, point_distance(dron.x, dron.y, x, y))
			dron.move_xmove = (x - dron.x) / dis
			dron.move_ymove = (y - dron.y) / dis
			dron.move_dis = dis / dron_vel[index]
		}
		dron.move_x = x
		dron.move_y = y
		campo_soltar(_orden)
	}
}