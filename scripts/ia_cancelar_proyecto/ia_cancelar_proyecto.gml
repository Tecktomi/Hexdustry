function ia_cancelar_proyecto(_exito = false, _aplazar = false){
	with control{
		var i = 0, j = 0, k = 0, e = null_edificio, f = null_edificio, l = null_linea, o = null_edificio, q = array_create(0, 0), r = null_receta, _rss = 0, _orden = array_create(0, 0)
		var len = 0, len_2 = 0, _meta = null_meta, _fallos = 0
		#region Registrar suministros
			if _exito and array_length(ia_queue) > 0 and (ia_queue[0][0] = ia_queue_producir or (ia_queue[0][0] = ia_queue_mejorar and (ia_queue[0][1] = IA_MEJORAR_MULAS or ia_queue[0][1] = IA_MEJORAR_EJERCITO))){
				r = (ia_queue[0][0] = ia_queue_producir) ? ia_receta(ia_queue[0][1]) : ia_receta_dron
				len = array_length(ia_build_queue)
				for(i = 0; i < len and r.fabrica >= 0; i++){
					q = ia_build_queue[i]
					if q[0] != id_taladro
						continue
					e = edificio_id[# q[2], q[3]]
					if e.index != id_taladro or e.jugador != JUGADOR_IA
						continue
					_rss = ia_taladro_rss(e.a, e.b, e.dir)
					len_2 = array_length(e.outputs)
					for(j = 0; j < len_2 and _rss >= 0; j++){
						o = e.outputs[j]
						if not tag_edificio_cinta[o.index] or ia_grid_camino[# o.a, o.b] != 0
							continue
						f = ia_fin_linea(o)
						if f = null_edificio
							continue
						#region Olvidar el suministro anterior
							for(k = array_length(ia_lineas) - 1; k >= 0; k--){
								l = ia_lineas[k]
								if l.suministro and l.rss = _rss and l.fa = f.a and l.fb = f.b
									array_delete(ia_lineas, k, 1)
							}
						#endregion
						l = ia_crear_linea(undefined, _rss, array_create(0, array_create(0, 0)), 0, max(1, ceil(ia_demanda_taladros(f, _rss, r.rss) - IA_DEMANDA_MARGEN)), o.a, o.b, f.a, f.b)
						l.pedidos = l.limite
						l.activos = [[e.a, e.b]]
						l.abierta = true
						array_push(ia_lineas, l)
						break
					}
				}
			}
		#endregion
		#region Cerrar línea
			l = ia_linea_activa
			ia_linea_activa = undefined
			if _exito and not is_undefined(l){
				q = l.cola[l.hasta - 1]
				l.pos = l.hasta
				l.pedidos++
				array_push(l.activos, [q[2], q[3]])
			}
		#endregion
		ia_build_pos = 0
		ia_temporizador = 0
		ia_reintentos = 0
		ia_orden_activa = false
		ia_plan = undefined
		array_resize(ia_build_queue, 0)
		if array_length(ia_queue) = 0
			exit
		_orden = array_shift(ia_queue)
		k = _orden[0] * 100 + _orden[1]
		if _orden[0] = ia_queue_producir
			for(i = 0; i < 2; i++)
				if ia_sin_toma[i] = _orden[1]{
					ia_sin_toma[i] = -1
					if _exito
						ia_orden_espera[ia_queue_mejorar * 100 + (i = 0 ? IA_MEJORAR_MULAS : IA_MEJORAR_EJERCITO)] = timer
				}
		if _exito{
			ia_orden_fallos[k] = 0
			#region Dar tiempo a que le llegue al silo
				for(i = ia_nuclear ? array_length(misiles_precio_id[MISIL_NUCLEAR]) - 1 : -1; i >= 0; i--){
					j = misiles_precio_id[MISIL_NUCLEAR, i]
					if k = ia_queue_mejorar * 100 + IA_MEJORAR_SILO or k = ia_queue_mejorar * 100 + IA_POTENCIAR + j or k = ia_queue_producir * 100 + j
						ia_orden_espera[ia_queue_mejorar * 100 + IA_POTENCIAR + j] = timer + IA_SILO_ESPERA
				}
			#endregion
			if ia_meta_orden = k
				ia_meta_orden = -1
			if _orden[0] = ia_queue_producir{
				r = ia_receta(_orden[1])
				ia_ritmo[_orden[1]] += r.credito
				#region Repetir la orden
					if r.fabrica < 0 and ia_falta(r) > -IA_META_HOLGURA and (r.rss = idr_cobre or jugador_recursos[JUGADOR_IA, idr_cobre] >= IA_RESERVA_COBRE + IA_META_COBRE){
						array_insert(ia_queue, 0, _orden)
						ia_orden_activa = true
						ia_orden_tiempo = timer
					}
				#endregion
			}
		}
		else if _aplazar
			ia_orden_espera[k] = timer + IA_ESTRATEGIA_ESPERA
		else{
			if ia_dificultad.segunda and ia_segunda = IA_SEGUNDA_LIBRE
				ia_segunda = IA_SEGUNDA_LISTA
			_meta = ia_meta()
			_fallos = ia_orden_fallos[k]
			if array_equals(_meta.orden, _orden) or (_orden[0] = ia_queue_producir and _meta.reserva[_orden[1]] > jugador_recursos[JUGADOR_IA, _orden[1]])
				_fallos = min(_fallos, IA_META_FALLOS)
			ia_orden_espera[k] = timer + IA_FALLO_ESPERA * power(2, _fallos)
			ia_orden_fallos[k] = min(ia_orden_fallos[k] + 1, IA_FALLOS_RENDIRSE)
		}
	}
}