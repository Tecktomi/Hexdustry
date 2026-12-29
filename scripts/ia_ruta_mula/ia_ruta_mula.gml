function ia_ruta_mula(_recursos, _origen, _destino, _tiles_usados, _refuerzo = false){
	with control{
		var _mulas = array_length(drones_jugador_index[JUGADOR_IA, idd_mula]), _puertos = array_create(0, array_create(2, 0)), _lista = array_create(0, null_edificio), _puerto = undefined, _min = infinity, _nuevo = false, n = array_length(ia_rutas_mula) + array_length(_recursos), i = 0, k = 0, m = 0, q = array_create(0, 0), a = 0, b = 0, ka = 0, kb = 0, d = 0
		var _xo = 0, _yo = 0, _xd = 0, _yd = 0, _io = 0, _id = 0, _viaje = 0, _caudal = 0, _directo = 0, len = 0, _caro = false, _lleno = false
		var _chunks = array_create(0, array_create(3, 0))
		if _mulas = 0 or not ia_desbloqueado(id_puerto_de_carga) or ia_distancia_celdas(_origen[2], _origen[3], _destino[2], _destino[3]) < IA_MULA_CELDAS
			return false
		_xo = pre_abtox[# _origen[2] + 1, _origen[3] + 1]
		_yo = pre_abtoy[# _origen[2] + 1, _origen[3] + 1]
		_xd = pre_abtox[# _destino[2] + 1, _destino[3] + 1]
		_yd = pre_abtoy[# _destino[2] + 1, _destino[3] + 1]
		#region Ver si las Mulas dan abasto
			_io = _origen[0]
			_id = _destino[0]
			_viaje = 2 * point_distance(_xo, _yo, _xd, _yd) / dron_vel[idd_mula]
			for(i = array_length(_recursos) - 1; i >= 0 and not _refuerzo; i--){
				_caudal = IA_MULA_CAUDAL
				if _io >= 0
					_caudal = (_io != id_almacen and edificio_proceso[_io] > 0) ? (_io = id_taladro ? IA_TALADRO_RENDIMIENTO : 1) / edificio_proceso[_io] : infinity
				if _id >= 0 and _id != id_nucleo
					_caudal = min(_caudal, recurso_combustion[_recursos[i]] > 0 ? 1 / recurso_combustion[_recursos[i]] : ((_id = id_horno or (_id = id_fabrica_de_concreto and recurso_comun(_recursos[i], _id) = idr_arena)) ? 2 : 1) / max(1, edificio_proceso[_id]))
				if is_infinity(_caudal)
					_caudal = IA_MULA_CAUDAL_ALMACEN
				if _caudal * _viaje / IA_MULA_CARGA > IA_MULA_OCUPACION
					return false
			}
		#endregion
		#region Reunir los puertos y contar las rutas
			_lista = edificios_jugador_index[JUGADOR_IA, id_puerto_de_carga]
			for(i = array_length(_lista) - 1; i >= 0; i--)
				array_push(_puertos, [_lista[i].a, _lista[i].b])
			for(i = array_length(ia_build_queue) - 1; i >= ia_build_pos; i--){
				q = ia_build_queue[i]
				if q[0] = id_puerto_de_carga
					array_push(_puertos, [q[2], q[3]])
				else if q[0] = -5
					n++
			}
			if n > _mulas * IA_MULA_RUTAS
				return false
		#endregion
		#region Usar el puerto con sitio que menos desvíe el viaje
			_directo = point_distance(_xo, _yo, _xd, _yd)
			_caro = not is_comprable(edificio_precio_id[id_puerto_de_carga], equipo_precio_num[JUGADOR_IA][id_puerto_de_carga], JUGADOR_IA, false)
			_lleno = array_length(_puertos) >= _mulas
			for(i = array_length(_puertos) - 1; i >= 0; i--){
				if ia_puerto_rutas(_puertos[i][0], _puertos[i][1]) + array_length(_recursos) > PUERTO_CARGA_INSTRUCCIONES
					continue
				a = pre_abtox[# _puertos[i][0] + 1, _puertos[i][1] + 1]
				b = pre_abtoy[# _puertos[i][0] + 1, _puertos[i][1] + 1]
				d = point_distance(a, b, _xo, _yo) + point_distance(a, b, _xd, _yd) - _directo
				if d < _min{
					_min = d
					_puerto = _puertos[i]
				}
			}
			if _min > IA_PUERTO_DESVIO and not _caro and not _lleno
				_puerto = undefined
			if is_undefined(_puerto) and _lleno
				return false
		#endregion
		if is_undefined(_puerto){
			if not is_comprable(edificio_precio_id[id_puerto_de_carga], equipo_precio_num[JUGADOR_IA][id_puerto_de_carga], JUGADOR_IA, false)
				return false
			#region Ordenar los chunks por lo que desvían el viaje
				for(ka = 0; ka < chunk_xsize; ka++)
					for(kb = 0; kb < chunk_ysize; kb++){
						a = (ka + 0.5) * CHUNK_WIDTH * 48
						b = (kb + 0.5) * CHUNK_HEIGHT * 14
						array_push(_chunks, [point_distance(a, b, _xo, _yo) + IA_PUERTO_PESO * point_distance(a, b, _xd, _yd), ka, kb])
					}
				array_sort(_chunks, ia_comparar)
			#endregion
			#region Buscar una celda libre
				len = array_length(_chunks)
				for(i = 0; i < len and is_undefined(_puerto); i++)
					for(k = CHUNK_WIDTH * CHUNK_HEIGHT - 1; k >= 0 and is_undefined(_puerto); k--){
						a = _chunks[i][1] * CHUNK_WIDTH + k mod CHUNK_WIDTH
						b = _chunks[i][2] * CHUNK_HEIGHT + k div CHUNK_WIDTH
						if a >= xsize or b >= ysize or _tiles_usados[# a, b]
							continue
						for(m = 0; m < 2; m++)
							if ia_solido_libre(a, b, m, edificio_size[id_puerto_de_carga], _tiles_usados){
								_puerto = [a, b]
								array_push(ia_build_queue, [id_puerto_de_carga, m, a, b])
								ia_marcar_celdas(get_size(a, b, m, edificio_size[id_puerto_de_carga]), _tiles_usados, true)
								break
							}
					}
				if is_undefined(_puerto)
					return false
			#endregion
		}
		for(i = array_length(_recursos) - 1; i >= 0; i--)
			array_push(ia_build_queue, [-5, _recursos[i], _origen[2], _origen[3], _destino[2], _destino[3], _puerto[0], _puerto[1]])
		return true
	}
}
