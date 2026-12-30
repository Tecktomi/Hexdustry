function ia_meta(){
	with control{
		var i = 0, j = 0, k = 0, t = 0, len = array_length(ia_obligatorios), len_2 = 0, r = null_receta, _objetivo = null_receta, _min = infinity, _tarda = 0
		var _previa = array_create(0, 0), _orden = array_create(0, 0), _reserva = array_create(0, 0), _precio = array_create(0, 0), _cola = array_create(0, 0)
		var _meta = {orden : array_create(2, -1), reserva : array_create(rss_max, 0)}
		for(i = 0; i < len and is_infinity(_min); i++){
			len_2 = array_length(ia_obligatorios[i])
			for(j = 0; j < len_2; j++){
				r = ia_receta(ia_obligatorios[i, j])
				if not r.posible or ia_ritmo[r.rss] > 0 or (r.modo >= 0 and array_length(ia_plantas(r.modo)) > 0)
					continue
				_previa = ia_requisito(r)
				if not is_undefined(_previa) and _previa[0] < 0
					continue
				#region Elegir la siguiente orden
					_objetivo = r
					_orden = [ia_queue_producir, r.rss]
					for(k = array_length(r.edificios) - 1; k >= 0; k--)
						if not ia_desbloqueado(r.edificios[k])
							break
					if k < 0 and not is_undefined(_previa){
						_objetivo = (_previa[0] = ia_queue_producir) ? ia_receta(_previa[1]) : (_previa[1] = IA_MEJORAR_ACIDO ? ia_receta_acido : null_receta)
						_orden = _previa
						for(k = array_length(_objetivo.edificios) - 1; k >= 0; k--)
							if not ia_desbloqueado(_objetivo.edificios[k])
								break
					}
					if k >= 0
						_orden = [ia_queue_investigar, ia_tecnologia_siguiente(_objetivo.edificios[k])]
				#endregion
				if timer < ia_orden_espera[_orden[0] * 100 + _orden[1]]
					continue
				#region Sumar lo que cuesta investigarlo y construirlo
					_reserva = array_create(rss_max, 0)
					for(k = array_length(_objetivo.previo_id) - 1; k >= 0; k--)
						_reserva[_objetivo.previo_id[k]] += _objetivo.previo_num[k]
					t = _objetivo.fabrica
					if t < 0 and array_length(_objetivo.edificios) > 0
						t = _objetivo.edificios[0]
					for(k = (t < 0) ? -1 : array_length(edificio_precio_id[t]) - 1; k >= 0; k--)
						if ia_etapa_rss[edificio_precio_id[t, k]] < 1
							_reserva[edificio_precio_id[t, k]] += equipo_precio_num[JUGADOR_IA][t, k]
					_cola = array_concat(array_create(0, 0), _objetivo.edificios)
					for(k = 0; k < array_length(_cola); k++){
						if _cola[k] = id_tunel_salida
							_cola[k] = id_tunel
						if ia_desbloqueado(_cola[k]) or array_get_index(_cola, _cola[k]) < k
							continue
						_cola = array_concat(_cola, tecnologia_prev[_cola[k]])
						_precio = ia_tecnologia_precio(_cola[k])
						for(t = array_length(_precio) - 1; t >= 0; t--)
							_reserva[tecnologia_precio_id[_cola[k], t]] += _precio[t]
					}
					if ia_meta_orden = _orden[0] * 100 + _orden[1]
						for(k = 0; k < rss_max; k++)
							_reserva[k] = max(_reserva[k], ia_meta_precio[k])
				#endregion
				#region Medir cuánto tarda en juntarse
					_tarda = 0
					for(k = 0; k < rss_max; k++)
						if _reserva[k] > jugador_recursos[JUGADOR_IA, k]
							_tarda = max(_tarda, ia_ritmo[k] > 0 ? (_reserva[k] - jugador_recursos[JUGADOR_IA, k]) / ia_ritmo[k] : infinity)
				#endregion
				if _tarda < _min{
					_min = _tarda
					_meta = {orden : _orden, reserva : _reserva}
				}
			}
		}
		return _meta
	}
}
