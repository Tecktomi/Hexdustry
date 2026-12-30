function ia_step(){
	with control{
		var a = 0, b = 0, c = 0, d = 0, e = null_edificio, f = null_fuente, i = 0, j = 0, k = 0, l = null_linea, m = 0, n = 0, o = 0, p = array_create(0, 0), q = array_create(0, 0), r = null_receta, t = 0, v = array_create(0, 0), aa = 0, bb = 0, dir = 0, index = 0, _lista = array_create(0, null_edificio), _res = array_create(0, null_linea), _ok = false, _tiles_usados = usable_grid_bool
		var len = 0, len_2 = 0, _elegido = 0, _puede = 0, _salud = 1, _dron = 0, _puntos = 0, _min = 0, instruction = 0, _dato = 0
		var _fallos = 0, _apagados = 0, _intentos = 0, len_3 = 0, _recuerdos = 0, _primero = 0, _hueco = 0, _dis = infinity
		var _activa = false, _libre = false, _parada = false, _listo = true, _alguno = false, _propia = false
		var _relevo = false, _desviar = false, _salada = false, _tocan = array_create(0, 0), _dueno = array_create(0, 0)
		var _ordenes = array_create(0, array_create(3, 0)), _demanda = array_create(0, 0), _previa = array_create(0, 0)
		var _mejoras = array_create(0, array_create(0, 0)), _tramo = array_create(0, 0), _marcas = array_create(0, 0), _chunks = array_create(0, 0)
		var _celdas = array_create(0, array_create(0, 0)), _huella = array_create(0, 0), _centrales = array_create(0, null_central), _linea = array_create(0, 0)
		var _origenes = array_create(0, array_create(2, 0)), _destinos = array_create(0, array_create(2, 0)), _parejas = array_create(0, array_create(5, 0))
		var _sueltas = array_create(0, null_edificio), temp_complex = array_create(0, 0), _borde = array_create(0, 0), _orden = array_create(0, 0)
		var _mulas = array_create(0, null_dron), _reparar = array_create(0, 0), _opciones = array_create(0, array_create(0, 0))
		var _orillas = array_create(0, array_create(0, 0)), _fuentes = array_create(0, null_fuente), _pareja = array_create(0, 0)
		var _plantillas = array_create(0, null_plantilla), _cercanas = array_create(0, array_create(0, 0)), _receta_previa = null_receta
		var _struct_find_rss = null_fuente, edificio = null_edificio, _campo = null_campo, _puerto = null_edificio
		var _incompleta = {fabrica : null_edificio, faltan : array_create(0, 0), lineas : array_create(0, array_create(0, 0))}, _apagada = null_edificio
		var _taladro = null_fuente, _relevada = null_linea, _yacimiento = null_yacimiento, _red = null_red, _central = null_central, _opcion = null_linea
		var _torre = null_nodo, _camino = null_camino, _ruta = null_ruta, _obra = null_obra, _primera = null_fuente, _segunda = null_fuente
		var _floja = {edificio : null_edificio, falta : 0}, _otro = null_edificio, _receptor = null_edificio, _bateria = {red : null_red, faltan : 0}
		var _potencia = {edificios : array_create(0, null_edificio), cintas : array_create(0, null_edificio), seca : false}, _receta = undefined, _salida = undefined
		var _construye = (timer mod ia_dificultad.construir = 0), _planifica = (timer mod ia_dificultad.planificar = 0), _espera_max = IA_TEMPORIZADOR div ia_dificultad.planificar
		var _silos = array_create(0, null_edificio), _urge = false, _sobras = false, _secundaria = false, _tiene = 0
		var _meta = null_meta, _total = array_create(0, 0), _fabrica_parada = undefined, _cuello = {puntos : 0, camino : array_create(0, 0)}
		#region Medir ingresos
			for(i = 0; i < rss_max; i++)
				ia_ingreso[i] += max(0, jugador_recursos[JUGADOR_IA, i] - ia_stock[i])
			if timer mod IA_ESTRATEGIA_ESPERA = 0
				for(i = 0; i < rss_max; i++){
					ia_ritmo[i] = lerp(ia_ritmo[i], ia_ingreso[i] * 3600 / IA_ESTRATEGIA_ESPERA, IA_RITMO_PESO)
					ia_ingreso[i] = 0
				}
		#endregion
		if array_length(edificios_jugador_index[JUGADOR_IA, id_nucleo]) = 0{
			IA = false
			exit
		}
		ia_linea_tope = IA_CINTA_TALADROS
		if ia_desbloqueado(id_cinta_rapida) and jugador_recursos[JUGADOR_IA, idr_bronce] >= IA_TRONCO_BRONCE
			ia_linea_tope *= edificio_proceso[id_cinta_transportadora] / edificio_proceso[id_cinta_rapida]
		#region Vender taladros agotados y rutas obsoletas
			if timer mod IA_ESTRATEGIA_ESPERA = 0{
				_lista = array_concat(edificios_jugador_index[JUGADOR_IA, id_taladro], edificios_jugador_index[JUGADOR_IA, id_taladro_electrico])
				len = array_length(_lista)
				for(i = 0; i < len; i++){
					e = _lista[i]
					if ia_taladro_rss(e.a, e.b, e.dir, e.index) = -1
						ia_vender(e)
				}
				_lista = edificios_jugador_index[JUGADOR_IA, id_taladro_de_explosion]
				for(i = array_length(_lista) - 1; i >= 0; i--){
					e = _lista[i]
					v = get_size(e.a, e.b, e.dir, edificio_size[e.index] + 2)
					for(j = array_length(v) - 2; j >= 0; j -= 2)
						if v[j] >= 0 and v[j + 1] >= 0 and v[j] < xsize and v[j + 1] < ysize and ore[# v[j], v[j + 1]] = ido_uranio
							break
					if j < 0
						ia_vender(e)
				}
				if is_undefined(ia_plan) and array_length(ia_build_queue) = 0 and array_length(repair_array[JUGADOR_IA]) = 0{
					#region Vender las fábricas del Uranio que se quedaron sin fuente de líquido
						_lista = array_concat(edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales], edificios_jugador_index[JUGADOR_IA, id_planta_de_enriquecimiento], edificios_jugador_index[JUGADOR_IA, id_silo_de_misiles])
						for(i = array_length(_lista) - 1; i >= 0; i--){
							e = _lista[i]
							for(j = array_length(e.flujo.edificios) - 1; j >= 0; j--)
								if edificio_flujo_consumo[e.flujo.edificios[j].index] < 0 or e.flujo.edificios[j].index = id_planta_quimica
									break
							if j < 0
								ia_vender(e)
						}
					#endregion
				}
				if is_undefined(ia_plan)
					remove_ruta_obsoleta(_tiles_usados)
			}
		#endregion
		#region Cuidar las rutas de Mulas
			if timer mod IA_ESTRATEGIA_ESPERA = 0 and array_length(ia_rutas_mula) > 0{
				#region Quitar las rutas rotas y rehacer las instrucciones perdidas
					for(i = array_length(ia_rutas_mula) - 1; i >= 0; i--){
						q = ia_rutas_mula[i]
						_ok = true
						for(j = 5; j > 0 and _ok; j -= 2){
							if q[j] < 0
								break
							e = edificio_id[# q[j], q[j + 1]]
							_ok = (e.a = q[j] and e.b = q[j + 1] and e.jugador = JUGADOR_IA and not tag_camino_o_tunel[e.index])
							if j = 5
								_puerto = e
						}
						if _ok{
							if q[1] < 0
								continue
							for(k = array_length(_puerto.instruccion) - 1; k >= 0; k--){
								_orden = _puerto.instruccion[k]
								if _orden[0] = q[0] and _orden[1] = q[1] and _orden[2] = q[2] and _orden[3] = q[3] and _orden[4] = q[4]
									break
							}
							if k < 0
								array_push(_puerto.instruccion, [q[0], q[1], q[2], q[3], q[4]])
							continue
						}
						j += 2
						#region Conservarla si se está reparando
							_reparar = repair_array[JUGADOR_IA]
							for(k = array_length(_reparar) - REPAIR_SIZE; k >= 0; k -= REPAIR_SIZE)
								if _reparar[k] = q[j] and _reparar[k + 1] = q[j + 1]
									break
							if k >= 0
								continue
						#endregion
						if j = 1 and array_get_index(ore_recurso, q[0]) >= 0
							q[1] = -1
						else
							swap_pop(ia_rutas_mula, i)
					}
				#endregion
				#region Repartir las Mulas entre los puertos
					_lista = edificios_jugador_index[JUGADOR_IA, id_puerto_de_carga]
					_mulas = drones_jugador_index[JUGADOR_IA, idd_mula]
					len = array_length(_lista)
					len_2 = array_length(_mulas)
					_tocan = array_create(len, 0)
					_dueno = array_create(len_2, -1)
					for(i = 0; i < len_2; i++)
						for(j = 0; j < len; j++)
							if _mulas[i].modo != DRON_IDLE and _mulas[i].target = _lista[j]{
								_dueno[i] = j
								_tocan[j]++
							}
					for(i = 0; i < len_2; i++){
						_elegido = -1
						_puede = 0
						for(j = 0; j < len; j++)
							if j != _dueno[i] and array_length(_lista[j].instruccion) / (_tocan[j] + 1) > _puede{
								_puede = array_length(_lista[j].instruccion) / (_tocan[j] + 1)
								_elegido = j
							}
						if _elegido < 0 or (_dueno[i] >= 0 and array_length(_lista[_dueno[i]].instruccion) > 0 and (_tocan[_elegido] > 0 or _tocan[_dueno[i]] < 2))
							continue
						if _dueno[i] >= 0
							_tocan[_dueno[i]]--
						_tocan[_elegido]++
						mover_dron(_mulas[i], _lista[_elegido].x, _lista[_elegido].y)
					}
				#endregion
			}
		#endregion
		#region Elegir las próximas órdenes
			_activa = array_length(ia_queue) > 0 and ia_orden_activa
			if _activa and timer - ia_orden_tiempo > IA_ORDEN_PACIENCIA{
				#region Recordar una meta que se queda a medias
					if ia_build_pos > 0 and ia_build_pos < array_length(ia_build_queue) and array_equals(ia_meta().orden, ia_queue[0]){
						ia_meta_orden = ia_queue[0][0] * 100 + ia_queue[0][1]
						ia_meta_precio = array_create(rss_max, 0)
					}
				#endregion
				ia_cancelar_proyecto()
				_activa = false
			}
			if array_length(ia_queue) = 0 or timer mod IA_ESTRATEGIA_ESPERA = 0{
				_demanda = array_create(rss_max, 0)
				_meta = ia_meta()
				array_resize(ia_queue, _activa ? 1 : 0)
				if ia_mulas_posibles and ia_ritmo[idr_aluminio] > 0 and array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) < DRONES_TIPO
					ia_demandar(_demanda, [idr_bronce], [IA_MULAS_BRONCE])
				len = array_length(ia_recetas)
				for(i = 0; i < len; i++){
					r = ia_recetas[i]
					if r.fabrica < 0
						_salud = min(_salud, ia_ritmo[r.rss] / (r.meta * IA_SALUD_META))
				}
				_salud = max(_salud, ia_personalidad.salud)
				#region Proponer las fábricas de drones
					_mejoras = ia_mejoras
					for(i = 0; i < 3; i++){
						_libre = true
						_tiene = -1
						len_2 = array_length(ia_ejercito[i])
						#region Vender la que ya no puede recibir algún material o ya tiene reemplazo
							for(n = 0; n < len_2 and _libre; n++){
								_dron = ia_ejercito[i, n]
								r = ia_receta_mejora[IA_MEJORAR_DRON + _dron]
								_lista = edificios_jugador_index[JUGADOR_IA, r.fabrica]
								for(k = array_length(_lista) - 1; k >= 0; k--)
									if _lista[k].select = _dron
										break
								if k < 0
									continue
								if ia_orden_activa and ia_queue[0][0] = ia_queue_mejorar
									_libre = true
								else if _tiene < 0
									_libre = is_undefined(ia_fabrica_parada(_lista[k], r))
								else
									_libre = (array_length(drones_jugador_index[JUGADOR_IA, ia_ejercito[i, _tiene]]) = 0)
								if not _libre
									ia_vender(_lista[k])
								if _tiene < 0
									_tiene = n
							}
						#endregion
						_secundaria = (i = 2 and (ia_dron_posible(idd_arana) or ia_dron_posible(idd_barco)))
						_puntos = (i = 0) ? IA_PUNTOS_MULAS : (_secundaria ? IA_PUNTOS_AEREO : IA_PUNTOS_EJERCITO) * ia_personalidad.ejercito
						for(n = 0; n < len_2 and _libre; n++){
							_dron = ia_ejercito[i, n]
							r = ia_receta_mejora[IA_MEJORAR_DRON + _dron]
							if _tiene >= 0 and r.fabrica = ia_receta_mejora[IA_MEJORAR_DRON + ia_ejercito[i, _tiene]].fabrica
								break
							_sobras = (_secundaria or r.liquido >= 0)
							_ok = (i = 0) ? ia_mulas_posibles : (array_contains(ia_tacticas, id_fabrica_de_drones) and ia_dron_posible(_dron))
							_reparar = repair_array[JUGADOR_IA]
							len = array_length(_reparar)
							for(k = 0; k < len and _ok; k += REPAIR_SIZE)
								_ok = (_reparar[k + 2] != r.fabrica)
							for(k = array_length(dron_precio_id[_dron]) - 1; k >= 0 and _ok; k--)
								if ia_ritmo[dron_precio_id[_dron, k]] < equipo_dron_precio_num[JUGADOR_IA][_dron, k] * IA_EJERCITO_RITMO{
									_ok = false
									if i > 0 and not _sobras and ia_personalidad.ejercito > 1
										_demanda[dron_precio_id[_dron, k]] = IA_DEMANDA_PESO
								}
							if _ok and _sobras{
								#region Usar solo lo que le sobra a la meta, al silo y a las tuberías de Ácido
									_ok = ia_sobra(dron_precio_id[_dron], equipo_dron_precio_num[JUGADOR_IA][_dron], _meta.reserva)
									_silos = edificios_jugador_index[JUGADOR_IA, id_silo_de_misiles]
									for(j = array_length(_silos) - 1; j >= 0; j--)
										for(k = array_length(dron_precio_id[_dron]) - 1; k >= 0 and _ok; k--)
											_ok = (_silos[j].carga[dron_precio_id[_dron, k]] >= _silos[j].carga_max[dron_precio_id[_dron, k]])
									if _ok and r.liquido = idl_acido{
										_lista = ia_plantas(0)
										for(k = array_length(_lista) - 1; k >= 0; k--)
											if 2 * _lista[k].flujo.almacen >= _lista[k].flujo.almacen_max
												break
										_ok = (k >= 0)
									}
								#endregion
							}
							for(k = _ok ? array_length(r.edificios) - 1 : -1; k >= 0; k--)
								if not ia_desbloqueado(r.edificios[k]){
									_mejoras = array_concat(_mejoras, [[r.edificios[k], _puntos]])
									_ok = false
								}
							if not _ok
								continue
							if ia_sin_toma[_dron] >= 0{
								if ia_orden_fallos[ia_queue_producir * 100 + ia_sin_toma[_dron]] = 0 and is_undefined(ia_requisito(ia_receta(ia_sin_toma[_dron])))
									ia_proponer(_ordenes, ia_queue_producir, ia_sin_toma[_dron], _puntos * _salud)
								else
									ia_sin_toma[_dron] = -1
							}
							else if (_sobras ? is_comprable(edificio_precio_id[r.fabrica], equipo_precio_num[JUGADOR_IA][r.fabrica], JUGADOR_IA, false) : not ia_demandar(_demanda, edificio_precio_id[r.fabrica], equipo_precio_num[JUGADOR_IA][r.fabrica])) and ia_sobra(edificio_precio_id[r.fabrica], equipo_precio_num[JUGADOR_IA][r.fabrica], _meta.reserva) and timer >= ia_orden_espera[ia_queue_mejorar * 100 + IA_MEJORAR_DRON + _dron]{
								ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_DRON + _dron, _puntos * _salud)
								break
							}
						}
					}
				#endregion
				if array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) > 0
					_mejoras = array_concat(_mejoras, [[id_puerto_de_carga, IA_PUNTOS_MULAS]])
				#region Proponer trabajo para las Mulas paradas
					if ia_desbloqueado(id_puerto_de_carga){
						_mulas = drones_jugador_index[JUGADOR_IA, idd_mula]
						n = 0
						for(i = array_length(_mulas) - 1; i >= 0; i--)
							n += (_mulas[i].modo = DRON_IDLE or (_mulas[i].modo = DRON_BUSCAR_INSTRUCCION and point_distance(_mulas[i].x, _mulas[i].y, _mulas[i].temp_target.center_x, _mulas[i].temp_target.center_y) <= 2 * dron_alcance[idd_mula]))
						if n > 0 and array_length(ia_rutas_mula) < array_length(_mulas) * IA_MULA_RUTAS
							ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_RUTAS, IA_PUNTOS_RUTAS * _salud)
					}
				#endregion
				#region Reunir materiales para investigar
					for(i = array_length(ia_tacticas) - 1; i >= 0 and ia_personalidad.curiosidad > 0; i--)
						if not ia_desbloqueado(ia_tacticas[i]){
							t = ia_tecnologia_siguiente(ia_tacticas[i])
							p = tecnologia_precio_id[t]
							q = ia_tecnologia_precio(t)
							#region Ver si está entrando lo que falta
								for(j = array_length(p) - 1; j >= 0; j--)
									if jugador_recursos[JUGADOR_IA, p[j]] < q[j] and ia_ritmo[p[j]] <= 0
										break
							#endregion
							if j < 0 and not ia_demandar(_demanda, p, q)
								_mejoras = array_concat(_mejoras, [[t, ia_personalidad.curiosidad]])
						}
				#endregion
				#region Dar más Explosivos al silo
					_silos = edificios_jugador_index[JUGADOR_IA, id_silo_de_misiles]
					_urge = false
					for(i = array_length(_silos) - 1; i >= 0; i--)
						_urge = _urge or _silos[i].carga[idr_explosivo] < _silos[i].carga_max[idr_explosivo]
					_lista = edificios_jugador_index[JUGADOR_IA, id_refineria_de_petroleo]
					for(i = array_length(_lista) - 1; i >= 0 and _urge; i--)
						if _lista[i].select = IA_MEZCLA_INCENDIARIO
							ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_MEZCLA, _salud)
				#endregion
				for(i = array_length(ia_recetas) - 1; i >= 0; i--){
					r = ia_recetas[i]
					if not r.posible or (r.modo >= 0 and array_length(ia_plantas(r.modo)) > 0)
						continue
					_previa = ia_requisito(r)
					if not is_undefined(_previa) and _previa[0] < 0
						continue
					_libre = true
					len = array_length(r.edificios)
					for(j = 0; j < len and _libre; j++)
						if not ia_desbloqueado(r.edificios[j]){
							_libre = false
							t = ia_tecnologia_siguiente(r.edificios[j])
						}
					if not _libre{
						_listo = _listo and r.etapa > ia_nivel + 1
						if not ia_demandar(_demanda, tecnologia_precio_id[t], ia_tecnologia_precio(t))
							ia_proponer(_ordenes, ia_queue_investigar, t, _salud * (r.peso + _demanda[r.rss]))
						continue
					}
					d = ia_falta(r, (r.fabrica >= 0 and _meta.reserva[r.rss] > jugador_recursos[JUGADOR_IA, r.rss]) ? IA_META_FALTA : 1)
					if r.fabrica = id_taladro_de_explosion and ia_nuclear and array_length(edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales]) > 0
						d = max(d, 1 - array_length(edificios_jugador_index[JUGADOR_IA, id_taladro_de_explosion]) / IA_URANIO_TALADROS)
					_urge = false
					for(j = array_length(_silos) - 1; j >= 0; j--)
						_urge = _urge or _silos[j].carga[r.rss] < _silos[j].carga_max[r.rss]
					if _urge and timer >= ia_orden_espera[ia_queue_mejorar * 100 + IA_POTENCIAR + r.rss] and ia_potenciables(r.rss).seca
						d = max(d, 1)
					if d < IA_PUNTOS_MIN and not _urge{
						_alguno = true
						continue
					}
					if r.etapa <= ia_nivel + 1 and ia_orden_fallos[ia_queue_producir * 100 + r.rss] < IA_FALLOS_RENDIRSE
						_listo = false
					if not is_undefined(_previa){
						#region Pedir antes lo que necesita
							_receta_previa = ia_receta_orden(_previa)
							for(j = array_length(_receta_previa.edificios) - 1; j >= 0; j--)
								if not ia_desbloqueado(_receta_previa.edificios[j])
									break
							if j >= 0{
								t = ia_tecnologia_siguiente(_receta_previa.edificios[j])
								if not ia_demandar(_demanda, tecnologia_precio_id[t], ia_tecnologia_precio(t))
									ia_proponer(_ordenes, ia_queue_investigar, t, _salud * r.peso)
							}
							else if not ia_demandar(_demanda, _receta_previa.previo_id, _receta_previa.previo_num)
								ia_proponer(_ordenes, _previa[0], _previa[1], d * r.peso * _salud)
						#endregion
						continue
					}
					#region Buscar una fábrica parada
						_parada = false
						if r.fabrica >= 0 and array_length(r.entradas) > 0{
							_lista = edificios_jugador_index[JUGADOR_IA, r.fabrica]
							len = array_length(_lista)
							for(j = 0; j < len and not _parada; j++)
								_parada = not is_undefined(ia_fabrica_parada(_lista[j], r))
						}
					#endregion
					if _parada{
						ia_proponer(_ordenes, ia_queue_producir, r.rss, (_urge ? max(1, d) : d) * IA_PESO_REABASTECER * _salud)
						continue
					}
					if d < IA_PUNTOS_MIN{
						_alguno = true
						continue
					}
					if r.fabrica = id_ensambladora and array_length(edificios_jugador_index[JUGADOR_IA, id_ensambladora]) >= IA_ENSAMBLADORAS_MAX
						continue
					if ia_demandar(_demanda, r.previo_id, r.previo_num)
						continue
					ia_proponer(_ordenes, ia_queue_producir, r.rss, d * (r.peso + _demanda[r.rss]) * (r.fabrica < 0 ? 1 : _salud))
				}
				if ia_desalar and jugador_recursos[JUGADOR_IA, idr_vidrio] > 0
					_mejoras = array_concat(_mejoras, [[id_planta_desalinizadora, IA_PUNTOS_DESALADORA]])
				if is_comprable(edificio_precio_id[id_bateria], equipo_precio_num[JUGADOR_IA][id_bateria], JUGADOR_IA, false) and ia_red_bateria().faltan > 0{
					if ia_desbloqueado(id_bateria)
						ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_BATERIAS, IA_PUNTOS_BATERIAS * _salud)
					else
						_mejoras = array_concat(_mejoras, [[id_bateria, IA_PUNTOS_BATERIAS]])
				}
				if is_comprable(edificio_precio_id[id_laser], equipo_precio_num[JUGADOR_IA][id_laser], JUGADOR_IA, false)
					_mejoras = array_concat(_mejoras, [[id_laser, IA_PUNTOS_LASER], [id_torre_de_alta_tension, IA_PUNTOS_ALTA_TENSION]])
				#region Proponer cintas rápidas donde convergen las rutas
					_cuello = ia_cuello_cintas()
					len = array_length(_cuello.camino) div 2
					if len > 0{
						if not ia_desbloqueado(id_cinta_rapida)
							_mejoras = array_concat(_mejoras, [[id_cinta_rapida, _cuello.puntos]])
						else if not ia_demandar(_demanda, edificio_precio_id[id_cinta_rapida], [equipo_precio_num[JUGADOR_IA][id_cinta_rapida, 0] * len, equipo_precio_num[JUGADOR_IA][id_cinta_rapida, 1] * len])
							ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_CINTAS, _cuello.puntos * _salud)
					}
				#endregion
				len = array_length(_mejoras)
				for(i = 0; i < len; i++)
					if not ia_desbloqueado(_mejoras[i][0]){
						t = ia_tecnologia_siguiente(_mejoras[i][0])
						if is_comprable(tecnologia_precio_id[t], ia_tecnologia_precio(t), JUGADOR_IA, false)
							ia_proponer(_ordenes, ia_queue_investigar, t, _salud * _mejoras[i][1])
					}
				if timer mod IA_ESTRATEGIA_ESPERA = 0{
					_apagada = ia_sin_energia
					ia_sin_energia = ia_red_floja().edificio
					if ia_sin_energia != null_edificio and not is_undefined(_apagada) and ia_sin_energia = _apagada
						ia_proponer(_ordenes, ia_queue_mejorar, IA_MEJORAR_ENERGIA, IA_PUNTOS_ENERGIA * _salud)
				}
				#region Proponer líneas que potencian edificios
					for(i = array_length(ia_opcionales) - 1; i >= 0; i--)
						if array_length(ia_potenciables(ia_opcionales[i]).edificios) > 0 and (array_length(ia_vetas[ia_opcionales[i]]) = 0 or (ia_desbloqueado(id_taladro_electrico) and not ia_demandar(_demanda, edificio_precio_id[id_taladro_electrico], equipo_precio_num[JUGADOR_IA][id_taladro_electrico])))
							ia_proponer(_ordenes, ia_queue_mejorar, IA_POTENCIAR + ia_opcionales[i], ((ia_desbloqueado(id_puerto_de_carga) and array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) > 0) ? IA_PUNTOS_ESTRATEGICAS : IA_PUNTOS_POTENCIAR) * _salud)
				#endregion
				#region Proponer lo que ya no le llega al silo
					for(i = array_length(_silos) > 0 ? array_length(misiles_precio_id[MISIL_NUCLEAR]) - 1 : -1; i >= 0; i--){
						k = misiles_precio_id[MISIL_NUCLEAR, i]
						if k != idr_uranio_enriquecido and timer >= ia_orden_espera[ia_queue_mejorar * 100 + IA_POTENCIAR + k] and array_length(ia_potenciables(k).edificios) > 0
							ia_proponer(_ordenes, ia_queue_mejorar, IA_POTENCIAR + k, IA_PUNTOS_SILO * _salud)
					}
				#endregion
				#region Proponer defensas
					if ia_ultimo_ataque > ia_ataque_visto + IA_ATAQUE_MEMORIA{
						ia_ataque_visto = ia_ultimo_ataque
						ia_ataques++
					}
					ia_medir_defensa()
					n = 0
					k = 0
					for(i = array_length(ia_chunk_construidos_array) - 1; i >= 0; i--){
						t = ia_chunk_defensa[# ia_chunk_construidos_array[i][0], ia_chunk_construidos_array[i][1]]
						k += max(0, -t)
						n += max(IA_DEFENSA_MINIMA * ia_personalidad.torres, -t)
					}
					if k > 0
						ia_proponer(_ordenes, ia_queue_defender, 0, IA_PUNTOS_DEFENSA * _salud * k / n + ((timer - ia_ultimo_ataque < IA_ATAQUE_MEMORIA and ia_ataque_visto > 0) ? IA_PUNTOS_ATAQUE : 0))
				#endregion
				if _listo and _alguno and ia_nivel < IA_NIVEL_MAX
					ia_nivel++
				#region Dejar solo lo que respeta la reserva de la meta
					for(i = array_length(_ordenes) - 1; i >= 0; i--){
						_orden = _ordenes[i]
						_ok = (_orden[0] != _meta.orden[0] or _orden[1] != _meta.orden[1])
						if _ok and _orden[0] = ia_queue_investigar
							_ok = ia_sobra(tecnologia_precio_id[_orden[1]], ia_tecnologia_precio(_orden[1]), _meta.reserva)
						else if _ok and _orden[0] = ia_queue_producir{
							r = ia_receta(_orden[1])
							_ok = ia_sobra(r.previo_id, r.previo_num, _meta.reserva)
						}
						if not _ok
							swap_pop(_ordenes, i)
					}
				#endregion
				#region Poner la meta la primera cuando ya se puede pagar
					_orden = _meta.orden
					if _orden[0] = ia_queue_investigar
						_ok = is_comprable(tecnologia_precio_id[_orden[1]], ia_tecnologia_precio(_orden[1]), JUGADOR_IA, false)
					else{
						r = (_orden[0] >= 0) ? ia_receta_orden(_orden) : null_receta
						_ok = (_orden[0] >= 0 and is_comprable(r.previo_id, r.previo_num, JUGADOR_IA, false))
						for(i = (ia_meta_orden = _orden[0] * 100 + _orden[1]) ? rss_max - 1 : -1; i >= 0 and _ok; i--)
							_ok = (jugador_recursos[JUGADOR_IA, i] >= ia_meta_precio[i])
					}
					if _ok and not (_activa and array_equals(ia_queue[0], _orden))
						array_push(_ordenes, [_orden[0], _orden[1], infinity])
				#endregion
				array_sort(_ordenes, function(p, q){
					return p[2] = q[2] ? (p[0] * 100 + p[1]) - (q[0] * 100 + q[1]) : sign(q[2] - p[2])
				})
				len = array_length(_ordenes)
				for(i = 0; i < len and array_length(ia_queue) < IA_ORDENES_MAX; i++)
					array_push(ia_queue, [_ordenes[i][0], _ordenes[i][1]])
			}
		#endregion
		ia_zonas = 0
		#region Reparar
			_reparar = repair_array[JUGADOR_IA]
			n = array_length(_reparar) div REPAIR_SIZE
			if n > 0 and _construye and timer - ia_ultimo_ataque >= IA_ATAQUE_ESPERA{
				ia_reparar_pos = (ia_reparar_pos + 1) mod n
				k = ia_reparar_pos * REPAIR_SIZE
				a = _reparar[k]
				b = _reparar[k + 1]
				index = _reparar[k + 2]
				dir = _reparar[k + 3]
				if (not tag_edificio_construible[index] and index != id_tunel_salida) or not check_colision(a, b, index, dir) or not ia_permitido(index, dir, a, b) or (edificio_bool[# a, b] and edificio_id[# a, b].jugador != JUGADOR_IA){
					array_delete(_reparar, k, REPAIR_SIZE)
					exit
				}
				if is_comprable(edificio_precio_id[index], equipo_precio_num[JUGADOR_IA][index], JUGADOR_IA, false) and reconstruir(_reparar, k, false, JUGADOR_IA, false) != null_edificio{
					ia_red_version++
					exit
				}
			}
		#endregion
		#region Relevar los taladros agotados
			if is_undefined(ia_plan) and _construye{
				#region Poner otro taladro a las rutas de Mulas
					if timer mod IA_ESTRATEGIA_ESPERA = 0
						for(i = array_length(ia_rutas_mula) - 1; i >= 0; i--){
							q = ia_rutas_mula[i]
							o = array_get_index(ore_recurso, q[0])
							if o < 0 or (q[1] >= 0 and edificio_id[# q[1], q[2]].index != id_taladro)
								continue
							if q[1] >= 0{
								if array_length(ia_rutas_mula) >= array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) * IA_MULA_RUTAS
									continue
								n = 0
								for(j = array_length(ia_rutas_mula) - 1; j >= 0; j--)
									n += (ia_rutas_mula[j][0] = q[0] and ia_rutas_mula[j][3] = q[3] and ia_rutas_mula[j][4] = q[4])
								if n >= ceil(ia_demanda_taladros(edificio_id[# q[3], q[4]], q[0], (q[0] = idr_hierro) ? idr_acero : -1) - IA_DEMANDA_MARGEN)
									continue
							}
							p = (q[1] < 0) ? [q[5], q[6]] : undefined
							#region Buscar el puerto con sitio más cercano
								_lista = edificios_jugador_index[JUGADOR_IA, id_puerto_de_carga]
								n = infinity
								for(j = (q[1] < 0) ? -1 : array_length(_lista) - 1; j >= 0; j--){
									d = ia_distancia_celdas(q[5], q[6], _lista[j].a, _lista[j].b)
									if d < n and ia_puerto_rutas(_lista[j].a, _lista[j].b) < PUERTO_CARGA_INSTRUCCIONES{
										n = d
										p = [_lista[j].a, _lista[j].b]
									}
								}
							#endregion
							if is_undefined(p)
								continue
							if not is_comprable(edificio_precio_id[id_taladro], equipo_precio_num[JUGADOR_IA][id_taladro], JUGADOR_IA, false) or jugador_recursos[JUGADOR_IA, idr_cobre] < IA_RESERVA_COBRE
								continue
							ia_zonas = ia_zona_recurso(q[0])
							ia_preparar_recalculo(_tiles_usados)
							n = array_length(ia_build_queue)
							_taladro = ia_find_rss(o, _tiles_usados, false, [q[5], q[6]])
							array_resize(ia_build_queue, n)
							ia_zonas = 0
							_ok = _taladro.flag and not _taladro.conectado
							if _ok and ia_construir(id_taladro, _taladro.dir, _taladro.ta, _taladro.tb, idl_agua) != null_edificio{
								ia_red_version++
								ia_marcar_construido(_taladro.ta, _taladro.tb)
								v = [q[0], _taladro.ta, _taladro.tb, q[3], q[4], p[0], p[1]]
								if q[1] < 0
									ia_rutas_mula[i] = v
								else
									array_push(ia_rutas_mula, v)
								array_push(edificio_id[# p[0], p[1]].instruccion, [v[0], v[1], v[2], v[3], v[4]])
							}
							else if q[1] < 0
								swap_pop(ia_rutas_mula, i)
							exit
						}
				#endregion
				#region Quitar de las líneas los taladros perdidos
					len = array_length(ia_lineas)
					for(i = 0; i < len; i++){
						l = ia_lineas[i]
						for(j = array_length(l.activos) - 1; j >= 0; j--){
							a = l.activos[j][0]
							b = l.activos[j][1]
							e = edificio_id[# a, b]
							if e.index != id_taladro or e.jugador != JUGADOR_IA{
								_reparar = repair_array[JUGADOR_IA]
								len_2 = array_length(_reparar)
								for(k = 0; k < len_2; k += REPAIR_SIZE)
									if _reparar[k] = a and _reparar[k + 1] = b and _reparar[k + 2] = id_taladro
										break
								if k < array_length(_reparar)
									continue
							}
							else{
								if ia_taladro_rss(e.a, e.b, e.dir) != -1
									continue
								ia_vender(e)
							}
							swap_pop(l.activos, j)
						}
					}
				#endregion
				#region Colocar la siguiente pieza de una línea
					len = array_length(ia_lineas)
					for(i = 0; i < len; i++){
						l = ia_lineas[i]
						if not l.abierta or l = ia_linea_activa or array_length(l.activos) >= l.pedidos
							continue
						len_2 = array_length(l.cola)
						for(; l.pos < len_2; l.pos++){
							q = l.cola[l.pos]
							index = q[0]
							if index = id_taladro{
								if not ia_taladro_util(q, l.rss)
									continue
							}
							else if ia_pieza_hecha(q)
								continue
							else if not ia_pieza_posible(q){
								array_resize(l.cola, l.pos)
								break
							}
							if not is_comprable(edificio_precio_id[index], equipo_precio_num[JUGADOR_IA][index], JUGADOR_IA, false)
								break
							k = array_get_index(edificio_precio_id[index], idr_cobre)
							if k >= 0 and l.rss != idr_cobre and jugador_recursos[JUGADOR_IA, idr_cobre] - equipo_precio_num[JUGADOR_IA][index, k] < IA_RESERVA_COBRE
								break
							if ia_construir(index, q[1], q[2], q[3], idl_agua) = null_edificio
								break
							ia_red_version++
							if tag_edificio_cinta[index]
								ia_grid_camino[# q[2], q[3]] = l.suministro ? 0 : 1 << l.rss
							ia_marcar_construido(q[2], q[3])
							l.pos++
							if index = id_taladro
								array_push(l.activos, [q[2], q[3]])
							exit
						}
					}
				#endregion
				len = array_length(ia_lineas)
				for(i = 0; i < len; i++){
					l = ia_lineas[i]
					if not l.abierta or l = ia_linea_activa or array_length(l.activos) >= max(1, l.pedidos) or timer < l.espera or ia_taladros_quedan(l) > 0
						continue
					if l.suministro{
						#region Buscar otra mena para el suministro
							e = edificio_id[# l.sa, l.sb]
							if ++l.intentos > IA_SUMINISTRO_INTENTOS or e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index]{
								array_delete(ia_lineas, i, 1)
								exit
							}
							l.espera = timer + IA_SUMINISTRO_ESPERA
							if edificio_id[# l.fa, l.fb].jugador != JUGADOR_IA
								exit
							_tramo = array_create(0, 0)
							_min = IA_SUMINISTRO_RADIO + 1
							repeat(IA_SUMINISTRO_TRAMO){
								array_push(_tramo, e.a, e.b)
								p = ia_avanzar(e)
								if p[0] < 0 or p[1] < 0 or p[0] >= xsize or p[1] >= ysize
									break
								e = edificio_id[# p[0], p[1]]
								if e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index]
									break
							}
							o = array_get_index(ore_recurso, l.rss)
							aa = -1
							len = min(xsize - 1, l.sa + IA_SUMINISTRO_RADIO)
							len_2 = min(ysize - 1, l.sb + 2 * IA_SUMINISTRO_RADIO)
							for(a = max(0, l.sa - IA_SUMINISTRO_RADIO); a <= len; a++)
								for(b = max(0, l.sb - 2 * IA_SUMINISTRO_RADIO); b <= len_2; b++){
									if ore[# a, b] != o or edificio_bool[# a, b] or ia_grid_real[# a, b] >= IA_PUENTE_DISTANCIA
										continue
									n = ia_distancia_celdas(a, b, l.sa, l.sb)
									if n < _min{
										_min = n
										aa = a
										bb = b
									}
								}
							if aa < 0
								exit
							ia_preparar_recalculo(_tiles_usados)
							_res = ia_trazar_lineas(ia_crear_yacimiento(o, ia_celdas_mena(aa, bb), true), _tiles_usados, 1, _tramo, [l.sa, l.sb])
							if array_length(_res) = 0
								exit
							_relevada = _res[0]
							n = 0
							len = array_length(_relevada.cola)
							for(k = 0; k < len and n < IA_SUMINISTRO_RELEVOS * l.limite; k++)
								n += (_relevada.cola[k][0] = id_taladro)
							array_resize(_relevada.cola, k)
							l.cola = _relevada.cola
							l.pos = 0
							l.tronco = _relevada.tronco
							l.sa = _relevada.sa
							l.sb = _relevada.sb
							l.espera = 0
							l.intentos = 0
							exit
						#endregion
					}
					if array_length(l.activos) > 0
						continue
					#region Volver a trazar un yacimiento agotado
						_yacimiento = l.yacimiento
						len_2 = array_length(ia_lineas)
						for(j = 0; j < len_2; j++)
							if ia_lineas[j].yacimiento = _yacimiento and (array_length(ia_lineas[j].activos) > 0 or ia_taladros_quedan(ia_lineas[j]) > 0)
								break
						if j < array_length(ia_lineas)
							continue
						n = 0
						for(j = array_length(ia_lineas) - 1; j >= 0; j--){
							l = ia_lineas[j]
							if l.yacimiento != _yacimiento
								continue
							n += l.pedidos
							#region Quitar las cintas sin uso
								for(k = array_length(l.cola) - 1; k >= l.tronco; k--){
									q = l.cola[k]
									e = edificio_id[# q[2], q[3]]
									if not tag_edificio_cinta[q[0]] or e.jugador != JUGADOR_IA or not tag_edificio_cinta[e.index] or array_length(e.inputs) > 0
										continue
									ia_vender(e)
									ia_grid_camino[# q[2], q[3]] = 0
								}
							#endregion
							array_delete(ia_lineas, j, 1)
						}
						ia_preparar_recalculo(_tiles_usados)
						_res = ia_trazar_lineas(_yacimiento, _tiles_usados)
						if array_length(_res) = 0
							swap_pop(ia_yacimientos, array_get_index(ia_yacimientos, _yacimiento))
						len = array_length(_res)
						for(j = 0; j < len; j++){
							l = _res[j]
							l.pedidos = min(l.limite, n)
							l.abierta = l.pedidos > 0
							n -= l.pedidos
							array_push(ia_lineas, l)
						}
						exit
					#endregion
				}
			}
		#endregion
		if array_length(ia_build_queue) = 0{
			if array_length(ia_queue) = 0
				exit
			if not is_undefined(ia_plan) and ia_plan.version = ia_red_version
				exit
			ia_plan = undefined
			instruction = ia_queue[0][0]
			_dato = ia_queue[0][1]
			#region Esperar el turno de planificar
				if instruction = ia_queue_mejorar and _dato = IA_MEJORAR_CINTAS and ia_temporizador > 0{
					if not _construye
						exit
				}
				else if _planifica
					ia_segunda = IA_SEGUNDA_LIBRE
				else{
					if ia_segunda != IA_SEGUNDA_LISTA
						exit
					ia_segunda = IA_SEGUNDA_USADA
				}
			#endregion
			if not ia_orden_activa{
				ia_orden_activa = true
				ia_orden_tiempo = timer
			}
			if instruction = ia_queue_investigar{
				if not ia_desbloqueado(_dato){
					_meta = ia_meta()
					t = ia_tecnologia_siguiente(_dato)
					if (_meta.orden[0] != ia_queue_investigar or _meta.orden[1] != t) and not ia_sobra(tecnologia_precio_id[t], ia_tecnologia_precio(t), _meta.reserva){
						ia_cancelar_proyecto(false, true)
						exit
					}
				}
				if ia_investigar(_dato)
					ia_cancelar_proyecto(true)
				exit
			}
			ds_grid_clear(_tiles_usados, false)
			ia_marcar_reparaciones(_tiles_usados)
			ia_reservar_lineas(_tiles_usados)
			ia_red_destinos()
			#region Marcar los chunks en uso
				ds_grid_clear(ia_chunk_extrae, 0)
				e = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
				a = floor(e.a / CHUNK_WIDTH)
				b = floor(e.b / CHUNK_HEIGHT)
				ds_grid_set_region(ia_chunk_extrae, max(0, a - 1), max(0, b - 1), min(chunk_xsize - 1, a + 1), min(chunk_ysize - 1, b + 1), -1)
				_lista = array_concat(edificios_jugador_index[JUGADOR_IA, id_taladro], edificios_jugador_index[JUGADOR_IA, id_taladro_electrico])
				len = array_length(_lista)
				for(i = 0; i < len; i++){
					e = _lista[i]
					k = ia_taladro_rss(e.a, e.b, e.dir, e.index)
					if k >= 0
						ia_reclamar_chunk(e.a, e.b, k + 1)
				}
				len = array_length(ia_industrias)
				for(i = 0; i < len; i++){
					_lista = edificios_jugador_index[JUGADOR_IA, ia_industrias[i]]
					len_2 = array_length(_lista)
					for(j = 0; j < len_2; j++){
						e = _lista[j]
						k = ia_chunk_rss[# floor(e.a / CHUNK_WIDTH), floor(e.b / CHUNK_HEIGHT)]
						if k >= 0 and (k & ~IA_ZONA_ARENA) = 0
							ia_reclamar_chunk(e.a, e.b, IA_CHUNK_INDUSTRIA)
					}
				}
				ds_grid_clear(ia_chunk_vecinos, 0)
				for(a = 0; a < chunk_xsize; a++)
					for(b = 0; b < chunk_ysize; b++)
						if ia_chunk_extrae[# a, b] > 0{
							ds_grid_add_region(ia_chunk_vecinos, max(0, a - 1), max(0, b - 1), min(chunk_xsize - 1, a + 1), min(chunk_ysize - 1, b + 1), 1)
							ia_chunk_vecinos[# a, b]--
						}
			#endregion
			#region Medir las redes eléctricas con energía de sobra
				ia_centrales = array_create(0, null_central)
				len = array_length(redes)
				for(i = 0; i < len; i++){
					_red = redes[i]
					if array_length(_red.edificios) = 0 or _red.edificios[0].jugador != JUGADOR_IA or _red.generacion <= 0
						continue
					_central = {fuentes : array_create(0, 0), sobra : red_produccion(_red)}
					len_2 = array_length(_red.edificios)
					for(j = 0; j < len_2; j++){
						e = _red.edificios[j]
						_central.sobra -= max(0, ia_consumo[e.index])
						if e.index = id_cable or tag_edificio_generador[e.index]
							array_push(_central.fuentes, e.a, e.b, e.center_x, e.center_y, e.index = id_cable)
					}
					if _central.sobra > 0
						array_push(ia_centrales, _central)
				}
			#endregion
			if instruction = ia_queue_producir{
				_receta = ia_receta(_dato)
				ia_zonas = _receta.zonas
			}
			ia_medir_bloqueo()
			if instruction = ia_queue_producir and _receta.fabrica < 0{
				ia_build_rss = _dato
				#region Ampliar una línea o abrir otra
					ia_linea_activa = undefined
					len = array_length(ia_lineas)
					for(i = 0; i < len; i++){
						l = ia_lineas[i]
						if l.abierta and not l.suministro and l.rss = _receta.rss and l.pedidos < l.limite and array_length(l.activos) >= l.pedidos and ia_tomar_piezas(l)
							exit
					}
					repeat(IA_LINEA_INTENTOS){
						#region Elegir la más barata
							_opciones = array_create(0, [0, 0, 0, null_linea])
							len = array_length(ia_lineas)
							for(i = 0; i < len; i++){
								l = ia_lineas[i]
								if l.abierta or l.rss != _receta.rss
									continue
								n = ia_taladros_quedan(l)
								if n > 0
									array_push(_opciones, [ia_coste_taladro(l.tronco, n), i, l.tronco, l])
							}
							len = array_length(ia_yacimientos)
							for(i = 0; i < len; i++){
								_yacimiento = ia_yacimientos[i]
								if _yacimiento.ore = _receta.ore and not _yacimiento.trazado
									array_push(_opciones, [_yacimiento.valor, IA_YACIMIENTO + i, _yacimiento.dis, _yacimiento])
							}
							array_sort(_opciones, ia_comparar)
							l = undefined
							n = jugador_recursos[JUGADOR_IA, idr_cobre] - equipo_precio_num[JUGADOR_IA][id_taladro, 0] - (_receta.rss = idr_cobre ? 0 : IA_RESERVA_COBRE)
							len = min(IA_YACIMIENTO_INTENTOS, array_length(_opciones))
							for(i = 0; i < len; i++){
								if _opciones[i][2] > n
									continue
								_opcion = _opciones[i][3]
								if _opciones[i][1] < IA_YACIMIENTO{
									l = _opcion
									break
								}
								ds_grid_copy(ia_tiles_copia, _tiles_usados)
								_res = ia_trazar_lineas(_opcion, _tiles_usados)
								if array_length(_res) > 0{
									_opcion.trazado = true
									ia_lineas = array_concat(ia_lineas, _res)
									l = _res[0]
									break
								}
								swap_pop(ia_yacimientos, array_get_index(ia_yacimientos, _opcion))
								ds_grid_copy(_tiles_usados, ia_tiles_copia)
							}
						#endregion
						if is_undefined(l)
							break
						l.abierta = true
						if ia_tomar_piezas(l)
							exit
					}
				#endregion
				#region Colocar un taladro suelto
					_struct_find_rss = ia_find_rss(_receta.ore, _tiles_usados)
					if not _struct_find_rss.flag{
						if _struct_find_rss.espera and jugador_recursos[JUGADOR_IA, idr_hierro] > 0 and ++ia_temporizador <= _espera_max
							exit
						ia_temporizador = 0
						ia_cancelar_proyecto()
						exit
					}
					if _struct_find_rss.dis > 0{
						array_push(ia_build_queue, [-2, ia_build_rss, _struct_find_rss.ta, _struct_find_rss.tb])
						if not ia_camino_nucleo(_struct_find_rss.a, _struct_find_rss.b, ia_build_rss, _tiles_usados){
							if ia_puente_espera and not _struct_find_rss.conectado and ++ia_temporizador <= _espera_max{
								array_resize(ia_build_queue, 0)
								exit
							}
							if _struct_find_rss.conectado
								array_resize(ia_build_queue, 1)
							else{
								array_push(ia_fallos, ia_build_rss, _struct_find_rss.ta, _struct_find_rss.tb, ia_isla_cerrada)
								ia_reintentar()
							}
						}
					}
					ia_temporizador = 0
				#endregion
			}
			else if instruction = ia_queue_defender{
				ia_build_rss = -1
				#region Medir la munición cerca de cada chunk
					_marcas = array_create(chunk_xsize * chunk_ysize, 0)
					_lista = ia_cintas()
					for(i = array_length(_lista) - 1; i >= 0; i--){
						e = _lista[i]
						c = e.a div CHUNK_WIDTH + (e.b div CHUNK_HEIGHT) * chunk_xsize
						_marcas[c] |= ia_grid_camino[# e.a, e.b]
					}
					m = ceil(IA_TORRE_DISTANCIA / CHUNK_WIDTH)
					n = ceil(IA_TORRE_DISTANCIA / CHUNK_HEIGHT)
					ds_grid_clear(ia_chunk_municion, 0)
					len = array_length(ia_torres)
					for(k = 0; k < len; k++){
						if array_length(ia_torres[k].procesos) = 0
							continue
						v = ia_torres[k].procesos[0].usa[0]
						t = 0
						for(i = array_length(v) - 1; i >= 0; i--)
							t |= 1 << v[i]
						ds_grid_clear(ia_grid_municion, 0)
						for(c = array_length(_marcas) - 1; c >= 0; c--)
							if (_marcas[c] & t) != 0{
								a = c mod chunk_xsize
								b = c div chunk_xsize
								ds_grid_set_region(ia_grid_municion, max(0, a - m), max(0, b - n), min(chunk_xsize - 1, a + m), min(chunk_ysize - 1, b + n), 1 << k)
							}
						ds_grid_add_grid_region(ia_chunk_municion, ia_grid_municion, 0, 0, chunk_xsize - 1, chunk_ysize - 1, 0, 0)
					}
				#endregion
				#region Colocar una torre
					_apagados = (ia_mulas_posibles and jugador_recursos[JUGADOR_IA, idr_aluminio] < IA_RESERVA_ALUMINIO) ? IA_LASER_INTENTOS : 0
					#region Ordenar los chunks por la defensa que les falta
						ia_medir_defensa()
						for(i = array_length(ia_chunk_construidos_array) - 1; i >= 0; i--){
							a = ia_chunk_construidos_array[i][0]
							b = ia_chunk_construidos_array[i][1]
							if ia_chunk_defensa[# a, b] < 0
								array_push(_chunks, [ia_chunk_defensa[# a, b] * random_range(IA_DEFENSA_AZAR, 1), a, b])
						}
						array_sort(_chunks, ia_comparar)
					#endregion
					len = array_length(_chunks)
					for(i = ia_temporizador; i < len and _fallos = 0; i++){
						a = _chunks[i, 1]
						b = _chunks[i, 2]
						_celdas = array_create(0, array_create(2, 0))
						e = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
						n = (a = e.a div CHUNK_WIDTH and b = e.b div CHUNK_HEIGHT) ? 1 : 0
						len_2 = min(xsize, (a + 1 + n) * CHUNK_WIDTH)
						len_3 = min(ysize, (b + 1 + n) * CHUNK_HEIGHT)
						for(aa = max(0, a - n) * CHUNK_WIDTH; aa < len_2; aa++)
							for(bb = max(0, b - n) * CHUNK_HEIGHT; bb < len_3; bb++)
								array_push(_celdas, [aa, bb])
						_celdas = array_barajar(_celdas)
						len_2 = array_length(ia_torres)
						for(k = 0; k < len_2 and _fallos = 0; k++){
							_torre = ia_torres[k]
							if (array_length(_torre.procesos) = 0 ? _apagados >= IA_LASER_INTENTOS : (ia_chunk_municion[# a, b] & (1 << k)) = 0) or (_torre.index != id_torre_basica and (not ia_desbloqueado(_torre.index) or not is_comprable(_torre.construir_id, _torre.construir_num, JUGADOR_IA, false)))
								continue
							_intentos = 0
							for(j = array_length(_celdas) - 1; j >= 0 and _intentos < IA_TORRE_INTENTOS; j--){
								aa = _celdas[j, 0]
								bb = _celdas[j, 1]
								if n > 0 and point_distance(pre_abtox[# aa + 1, bb + 1], pre_abtoy[# aa + 1, bb + 1], e.center_x, e.center_y) + TILE_WIDTH > edificio_alcance[_torre.index]
									continue
								if ia_grid_real[# aa, bb] >= IA_PUENTE_DISTANCIA or not ia_permitido(_torre.index, 0, aa, bb) or not check_colision(aa, bb, _torre.index, 0)
									continue
								_huella = get_size(aa, bb, 0, edificio_size[_torre.index])
								len_3 = array_length(_huella)
								for(m = 0; m < len_3; m += 2)
									if _tiles_usados[# _huella[m], _huella[m + 1]]
										break
								if m < array_length(_huella)
									continue
								if array_length(_torre.procesos) = 0
									ds_grid_copy(ia_tiles_copia, _tiles_usados)
								array_push(ia_build_queue, [_torre.index, 0, aa, bb])
								ia_marcar_celdas(_huella, _tiles_usados, true)
								if array_length(_torre.procesos) = 0{
									if ia_plan_energia(_torre.index, 0, aa, bb, _tiles_usados, true)
										exit
									array_resize(ia_build_queue, 0)
									ds_grid_copy(_tiles_usados, ia_tiles_copia)
									_apagados++
									break
								}
								ds_grid_clear(usable_grid_real, infinity)
								if edificio_size[_torre.index] = 1{
									_camino = ia_camino_recurso(aa, bb, _torre.procesos[0].usa[0], usable_grid_real, IA_TORRE_DISTANCIA, _tiles_usados)
									if _camino.done and ia_camino_atob(_camino.a, _camino.b, aa, bb, usable_grid_real, _tiles_usados, _camino.rss)
										exit
								}
								else{
									#region Entrar por una celda vecina libre
										v = get_arround(aa, bb, 0, edificio_size[_torre.index])
										len_3 = array_length(v)
										for(m = 0; m < len_3; m += 2){
											aa = v[m]
											bb = v[m + 1]
											if ia_celda_libre(aa, bb, _tiles_usados) and not ia_contacto_ajeno(aa, bb, -1, _tiles_usados)
												break
										}
										if m < array_length(v){
											ds_grid_copy(ia_tiles_copia, _tiles_usados)
											_camino = ia_camino_recurso(aa, bb, _torre.procesos[0].usa[0], usable_grid_real, IA_TORRE_DISTANCIA, _tiles_usados)
											if _camino.done and ia_camino_atob(_camino.a, _camino.b, aa, bb, usable_grid_real, _tiles_usados, _camino.rss){
												for(n = 0; n < 6; n++){
													q = next_to(aa, bb, n)
													if check_tile_usado(q[0], q[1], _huella)
														dir = n
												}
												array_push(ia_build_queue, [id_cinta_transportadora, dir, aa, bb])
												exit
											}
											ds_grid_copy(_tiles_usados, ia_tiles_copia)
										}
									#endregion
								}
								array_resize(ia_build_queue, 0)
								ia_marcar_celdas(_huella, _tiles_usados, false)
								if _torre.index = id_torre_basica{
									_fallos++
									break
								}
								_intentos++
							}
						}
					}
					if _fallos > 0 and ++ia_temporizador < IA_TORRE_INTENTOS
						exit
					ia_cancelar_proyecto()
				#endregion
			}
			else if instruction = ia_queue_producir{
				if _receta.espera >= 0 and not is_comprable(edificio_precio_id[_receta.espera], equipo_precio_num[JUGADOR_IA][_receta.espera], JUGADOR_IA, false){
					#region Esperar los materiales
						if ia_temporizador = 0
							ia_espera = ia_avance_precio(_receta.espera)
						if ++ia_temporizador <= _espera_max
							exit
						ia_temporizador = 0
						if ia_avance_precio(_receta.espera) <= ia_espera
							ia_cancelar_proyecto()
						exit
					#endregion
				}
				_recuerdos = array_length(ia_fallos_horno)
				ia_temporizador = 0
				ia_plan_culpa = -1
				#region Reabastecer una fábrica parada
					_intentos = 0
					_fabrica_parada = undefined
					_lista = edificios_jugador_index[JUGADOR_IA, _receta.fabrica]
					len = array_length(_lista)
					for(i = 0; i < len and _intentos < IA_REABASTECER_INTENTOS; i++){
						_incompleta = ia_fabrica_parada(_lista[i], _receta)
						if is_undefined(_incompleta)
							continue
						_fabrica_parada = _incompleta
						len_2 = array_length(_fabrica_parada.faltan)
						#region Ver si queda algún relevo de lo que falta
							for(j = array_length(ia_lineas) - 1; j >= 0; j--){
								l = ia_lineas[j]
								if not l.suministro or l.fa != _fabrica_parada.fabrica.a or l.fb != _fabrica_parada.fabrica.b
									continue
								for(k = len_2 - 1; k >= 0; k--)
									if array_contains(_receta.entradas[_fabrica_parada.faltan[k]], l.rss)
										break
								if k >= 0
									break
							}
							_relevo = (j >= 0)
						#endregion
						if array_length(_fabrica_parada.lineas) < len_2{
							if _relevo
								continue
							#region Reabastecerla con Mulas
								_ok = (array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) > 0)
								if _ok{
									ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
									for(j = 0; j < len_2 and _ok; j++){
										f = ia_find_fuente(_receta.entradas[_fabrica_parada.faltan[j]], _tiles_usados, [_fabrica_parada.fabrica.a, _fabrica_parada.fabrica.b])
										_ok = f.flag and not is_undefined(f.orig) and ia_ruta_mula([f.sale], f.orig, [_fabrica_parada.fabrica.index, _fabrica_parada.fabrica.dir, _fabrica_parada.fabrica.a, _fabrica_parada.fabrica.b], _tiles_usados)
									}
									if _ok and ia_energia_cola(_tiles_usados)
										exit
								}
							#endregion
							ia_vender(_fabrica_parada.fabrica)
							ia_cancelar_proyecto()
							exit
						}
						if _intentos++ = 0{
							_centrales = variable_clone(ia_centrales)
							ds_grid_copy(ia_tiles_copia, _tiles_usados)
						}
						ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
						array_push(ia_build_queue, [-1, -1])
						_ok = true
						for(j = 0; j < len_2 and _ok; j++){
							k = _fabrica_parada.faltan[j]
							_linea = _fabrica_parada.lineas[j]
							m = 2 * (array_length(_linea) div 4)
							f = ia_find_fuente(_receta.entradas[k], _tiles_usados, [_linea[m], _linea[m + 1]])
							_ok = f.flag
							if not _ok
								break
							ia_plan_fuentes[k] = [f.rss, f.ta, f.tb]
							ia_plan_culpa = k
							_ok = (ia_distancia_celdas(f.a, f.b, _linea[m], _linea[m + 1]) <= IA_REABASTECER_DISTANCIA)
							if _ok{
								#region Unir la fuente con la línea seca
									_ruta = ia_bfs(f.a, f.b, _linea, _tiles_usados, IA_BFS_MAX, f.sale)
									_ok = _ruta.done and ia_camino_atob(f.a, f.b, _linea[0], _linea[1], _ruta.bfs, _tiles_usados, f.sale)
									ds_grid_destroy(_ruta.bfs)
								#endregion
							}
							if not _ok
								ia_recordar_fallo()
						}
						if _ok{
							#region Dar energía a lo planeado
								_ok = ia_energia_cola(_tiles_usados)
								if not _ok{
									ia_plan_culpa = -1
									ia_recordar_fallo()
								}
							#endregion
						}
						if _ok
							exit
						array_resize(ia_build_queue, 0)
						ds_grid_copy(_tiles_usados, ia_tiles_copia)
						ia_centrales = variable_clone(_centrales)
						if not _relevo{
							ia_vender(_fabrica_parada.fabrica)
							ia_cancelar_proyecto()
							exit
						}
						array_push(ia_fallos_horno, IA_FABRICA + _receta.fabrica, _fabrica_parada.fabrica.a, _fabrica_parada.fabrica.b)
					}
					ia_plan_culpa = -1
				#endregion
				_ok = is_comprable(_receta.previo_id, _receta.previo_num, JUGADOR_IA, false)
				if not _ok and is_undefined(_fabrica_parada){
					array_shift(ia_queue)
					ia_orden_activa = false
					exit
				}
				if _ok and array_length(_receta.entradas) = 0{
					#region Planear junto a un depósito
						_orillas = ia_orillas[_receta.liquido]
						len = array_length(_orillas)
						for(i = 0; i < len; i++){
							a = _orillas[i][1]
							b = _orillas[i][2]
							if ia_fallo_horno(a, b, IA_DEPOSITO + _receta.liquido)
								continue
							ia_plan_fuentes = [[IA_DEPOSITO + _receta.liquido, a, b], array_create(0, 0)]
							ia_iniciar_plan(_receta, ia_crear_obra(_receta.plantillas, array_create(0, {a : 0, b : 0, rss : 0}), _receta.rss, _receta.extras,, [{a : a, b : b}]), a, b, _tiles_usados)
							exit
						}
					#endregion
				}
				else if _ok and _receta.fabrica = id_ensambladora{
					if ia_planear_tomas(_receta, _receta.plantillas, _receta.rss, [idr_cobre, idr_plastico], ia_orden_fallos[ia_queue_producir * 100 + _receta.rss], _tiles_usados)
						exit
				}
				else if _ok and ia_pegado_fallo != ia_red_version and _receta.fabrica >= 0 and _receta.liquido < 0 and array_length(_receta.entradas) = 2 and array_length(_receta.extras) = 0{
					#region Planear pegado a una cinta
						ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
						_obra = ia_crear_obra(_receta.plantillas, array_create(0, {a : 0, b : 0, rss : 0}), _receta.rss)
						_obra.pegado = true
						ia_iniciar_plan(_receta, _obra, 0, 0, _tiles_usados)
						ia_plan.fase = IA_FASE_PEGAR
						exit
					#endregion
				}
				else if _ok and array_length(_receta.entradas) = 1{
					if ia_planear_fuente(_receta, ia_orden_fallos[ia_queue_producir * 100 + _receta.rss], _tiles_usados)
						exit
				}
				else if _ok{
					#region Planear entre dos fuentes
						_primero = _receta.primero
						_desviar = _receta.desviar
						_fuentes = [undefined, undefined]
						for(k = 0; k < 2; k++)
							if ia_en_linea(_receta.entradas[k]){
								_primero = 1 - k
								_desviar = true
							}
						k = _primero
						repeat(2){
							_ok = false
							if _desviar and k != _primero{
								_primera = _fuentes[_primero]
								ds_grid_clear(usable_grid_real, infinity)
								f = ia_camino_recurso(_primera.a, _primera.b, _receta.entradas[k], usable_grid_real, IA_HORNO_DISTANCIA, _tiles_usados, get_arround(_primera.ta, _primera.tb, _primera.dir, edificio_size[_primera.index]))
								_ok = f.done
							}
							if _ok{
								f.sale = f.rss
								f.index = -1
								f.orig = undefined
								ia_plan_fuentes[k] = array_create(0, 0)
							}
							else{
								f = ia_find_fuente(_receta.entradas[k], _tiles_usados)
								_ok = f.flag
								if not _ok
									break
								ia_plan_fuentes[k] = [f.rss, f.ta, f.tb]
							}
							if k = _primero
								_tiles_usados[# f.a, f.b] = true
							_fuentes[k] = f
							k = 1 - k
						}
						if _ok{
							_primera = _fuentes[0]
							_segunda = _fuentes[1]
							_tiles_usados[# _primera.a, _primera.b] = true
							_tiles_usados[# _segunda.a, _segunda.b] = true
							a = _primera.a
							b = _primera.b
							if _primera.index != id_taladro_electrico{
								aa = floor((pre_abtox[# _primera.a + 1, _primera.b + 1] + pre_abtox[# _segunda.a + 1, _segunda.b + 1]) / 2)
								bb = floor((pre_abtoy[# _primera.a + 1, _primera.b + 1] + pre_abtoy[# _segunda.a + 1, _segunda.b + 1]) / 2)
								a = clamp(xytoa(aa, bb), 0, xsize - 1)
								b = clamp(xytob(aa, bb), 0, ysize - 1)
							}
							_salada = array_length(_receta.saladas) > 0 and ia_grid_dulce[# a, b] > ia_grid_salada[# a, b] + IA_AGUA_VENTAJA and (ia_orden_fallos[ia_queue_producir * 100 + _receta.rss] & 1) = 0 and ia_desbloqueado(id_planta_desalinizadora) and is_comprable(edificio_precio_id[id_planta_desalinizadora], equipo_precio_num[JUGADOR_IA][id_planta_desalinizadora], JUGADOR_IA, false)
							ia_iniciar_plan(_receta, ia_crear_obra(_salada ? _receta.saladas : _receta.plantillas, [{a : _primera.a, b : _primera.b, rss : _primera.sale, orig : _primera.orig}, {a : _segunda.a, b : _segunda.b, rss : _segunda.sale, orig : _segunda.orig}], _receta.rss, _salada ? array_concat(_receta.extras, [ia_edificio_sale[id_planta_desalinizadora]]) : _receta.extras), a, b, _tiles_usados)
							exit
						}
					#endregion
				}
				ia_fallar_receta(_receta, _recuerdos)
			}
			else if instruction = ia_queue_mejorar{
				if _dato = IA_MEJORAR_ENERGIA{
					#region Reforzar la red eléctrica más floja
						_floja = ia_red_floja()
						e = _floja.edificio
						_ok = false
						if e != null_edificio{
							if _floja.falta >= -ia_consumo[id_turbina] / 2 and ia_plan_central(_floja.falta, e.a, e.b, _tiles_usados)
								_ok = ia_cables(ia_centrales[array_length(ia_centrales) - 1].fuentes, e.index, e.dir, e.a, e.b, _tiles_usados)
							else
								_ok = ia_plan_generadores(min(_floja.falta, -IA_REFUERZO_MAX * ia_consumo[id_generador]), e.index, e.dir, e.a, e.b, _tiles_usados)
						}
						if not _ok
							ia_cancelar_proyecto()
					#endregion
				}
				else if _dato = IA_MEJORAR_ACIDO{
					if is_comprable(ia_receta_acido.previo_id, ia_receta_acido.previo_num, JUGADOR_IA, false) and ia_planear_fuente(ia_receta_acido, ia_orden_fallos[ia_queue_mejorar * 100 + IA_MEJORAR_ACIDO], _tiles_usados)
						exit
					ia_cancelar_proyecto()
				}
				else if _dato = IA_MEJORAR_RUTAS{
					#region Reforzar con Mulas lo que ya existe
						#region Reunir lo que tiene sobras
							_lista = array_concat(edificios_jugador_index[JUGADOR_IA, id_taladro], edificios_jugador_index[JUGADOR_IA, id_taladro_electrico])
							for(i = array_length(_lista) - 1; i >= 0; i--){
								e = _lista[i]
								c = ia_sale(e)
								if c >= 0 and e.carga[c] >= IA_RUTA_SOBRA and not ia_con_mula(1, e.a, e.b)
									array_push(_origenes, [e, c])
							}
							for(i = array_length(ia_industrias) - 1; i >= 0; i--){
								if ia_industrias[i] = id_planta_de_enriquecimiento
									continue
								_lista = edificios_jugador_index[JUGADOR_IA, ia_industrias[i]]
								v = edificio_output_id[ia_industrias[i]]
								for(j = array_length(_lista) - 1; j >= 0; j--)
									for(k = array_length(v) - 1; k >= 0; k--)
										if _lista[j].carga[v[k]] >= IA_RUTA_SOBRA and not ia_con_mula(1, _lista[j].a, _lista[j].b)
											array_push(_origenes, [_lista[j], v[k]])
							}
						#endregion
						#region Reunir lo que va corto
							for(i = array_length(ia_lineas) - 1; i >= 0; i--){
								l = ia_lineas[i]
								if not l.suministro
									continue
								e = edificio_id[# l.fa, l.fb]
								if e.jugador = JUGADOR_IA and ia_es_industria[e.index] and e.carga[l.rss] < 1
									array_push(_destinos, [e, l.rss])
							}
							for(i = array_length(ia_industrias) - 1; i >= 0; i--){
								if ia_industrias[i] = id_horno
									continue
								_lista = edificios_jugador_index[JUGADOR_IA, ia_industrias[i]]
								for(j = array_length(_lista) - 1; j >= 0; j--)
									array_push(_destinos, [_lista[j], -1])
							}
						#endregion
						#region Emparejar sobras y faltas
							e = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
							for(i = array_length(_origenes) - 1; i >= 0; i--){
								_otro = _origenes[i][0]
								c = _origenes[i][1]
								for(j = array_length(_destinos) - 1; j >= 0; j--){
									_receptor = _destinos[j][0]
									if _receptor = _otro or (_destinos[j][1] >= 0 ? _destinos[j][1] != c : (_receptor.carga_max[c] < IA_RUTA_SOBRA or _receptor.carga[recurso_comun(c, _receptor.index)] >= 2)) or mula_hueco(c, _receptor) < IA_RUTA_SOBRA or ia_con_mula(3, _receptor.a, _receptor.b, [c])
										continue
									array_push(_parejas, [point_distance(_otro.center_x, _otro.center_y, _receptor.center_x, _receptor.center_y) / IA_RUTA_LEJOS - ((array_contains(ia_opcionales, c) or ia_subproducto[c] >= 0) ? IA_BONO_ESTRATEGICA : IA_RUTA_BONO), array_length(_parejas), _otro, _receptor, c])
								}
								if not is_undefined(ia_receta(c))
									array_push(_parejas, [point_distance(_otro.center_x, _otro.center_y, e.center_x, e.center_y) / IA_RUTA_LEJOS - IA_RUTA_FALTA * ia_falta(ia_receta(c)), array_length(_parejas), _otro, e, c])
							}
							array_sort(_parejas, ia_comparar)
						#endregion
						n = 0
						len = array_length(_parejas)
						_hueco = floor(array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) * IA_MULA_RUTAS * IA_RUTAS_NUCLEO)
						for(i = array_length(ia_rutas_mula) - 1; i >= 0; i--)
							_hueco -= (ia_rutas_mula[i][3] = e.a and ia_rutas_mula[i][4] = e.b)
						for(i = 0; i < len and n < IA_RUTA_LISTA; i++){
							_pareja = _parejas[i]
							if ia_con_mula(1, _pareja[2].a, _pareja[2].b) or (_pareja[3].index != id_nucleo and ia_con_mula(3, _pareja[3].a, _pareja[3].b, [_pareja[4]]))
								continue
							if _pareja[3].index = id_nucleo and _hueco-- <= 0
								continue
							n += ia_ruta_mula([_pareja[4]], [_pareja[2].index, _pareja[2].dir, _pareja[2].a, _pareja[2].b], [_pareja[3].index, _pareja[3].dir, _pareja[3].a, _pareja[3].b], _tiles_usados, true)
						}
						if n = 0
							ia_cancelar_proyecto()
						exit
					#endregion
				}
				else if _dato = IA_MEJORAR_BATERIAS{
					#region Colocar baterías junto a los generadores
						_bateria = ia_red_bateria()
						_lista = _bateria.red.edificios
						n = min(_bateria.faltan, jugador_recursos[JUGADOR_IA, idr_bateria] div equipo_precio_num[JUGADOR_IA][id_bateria, array_get_index(edificio_precio_id[id_bateria], idr_bateria)])
						len = array_length(_lista)
						for(i = 0; i < len and n > 0; i++){
							e = _lista[i]
							if not tag_edificio_generador[e.index] or e.index = id_bateria
								continue
							v = get_arround(e.a, e.b, e.dir, edificio_size[e.index])
							for(j = array_length(v) - 2; j >= 0 and n > 0; j -= 2){
								if v[j] < 0 or v[j + 1] < 0 or v[j] >= xsize or v[j + 1] >= ysize or not ia_solido_libre(v[j], v[j + 1], 0, 1, _tiles_usados)
									continue
								for(k = 0; k < 6; k++){
									p = next_to(v[j], v[j + 1], k)
									if p[0] >= 0 and p[1] >= 0 and p[0] < xsize and p[1] < ysize and edificio_bool[# p[0], p[1]] and (tag_camino_o_tunel[edificio_id[# p[0], p[1]].index] or tag_edificio_taladro[edificio_id[# p[0], p[1]].index])
										break
								}
								if k < 6
									continue
								array_push(ia_build_queue, [id_bateria, 0, v[j], v[j + 1]])
								_tiles_usados[# v[j], v[j + 1]] = true
								n--
							}
						}
						if array_length(ia_build_queue) = 0{
							if len > 0
								array_push(ia_fallos_horno, IA_POTENCIA + idr_bateria, _lista[0].a, _lista[0].b)
							ia_cancelar_proyecto()
						}
						exit
					#endregion
				}
				else if _dato = IA_MEJORAR_MEZCLA or _dato = IA_MEJORAR_MEZCLA + 1{
					#region Mezclar otro producto en una refinería
						_lista = edificios_jugador_index[JUGADOR_IA, id_refineria_de_petroleo]
						k = (_dato = IA_MEJORAR_MEZCLA) ? idr_compuesto_incendiario : idr_azufre
						for(i = array_length(_lista) - 1; i >= 0; i--){
							e = _lista[i]
							_urge = (k = idr_compuesto_incendiario and e.select = IA_MEZCLA_INCENDIARIO and array_length(edificios_jugador_index[JUGADOR_IA, id_silo_de_misiles]) > 0)
							if (e.select != REFINERIA_PLASTICO and not _urge) or array_length(e.outputs) = 0
								continue
							array_push(ia_build_queue, [-4, k = idr_azufre ? IA_MEZCLA_AZUFRE : (_urge ? IA_NUCLEAR_MEZCLA : IA_MEZCLA_INCENDIARIO), e.a, e.b])
							for(j = array_length(e.outputs) - 1; j >= 0; j--)
								array_push(ia_build_queue, [-3, k, e.outputs[j].a, e.outputs[j].b])
							exit
						}
						ia_cancelar_proyecto()
					#endregion
				}
				else if _dato >= IA_MEJORAR_DRON{
					#region Planear la fábrica de drones
						r = ia_receta_mejora[_dato]
						if r.liquido = idl_acido
							ia_medir_acido(ia_plantas(0))
						if ia_planear_tomas(r, r.plantillas, -1, dron_precio_id[_dato - IA_MEJORAR_DRON], ia_orden_fallos[ia_queue_mejorar * 100 + _dato], _tiles_usados)
							exit
						ia_cancelar_proyecto()
					#endregion
				}
				else if _dato = IA_MEJORAR_REFINAR or _dato = IA_MEJORAR_ENRIQUECER{
					#region Pegar la refinería o la planta a la línea del Uranio
						r = ia_receta_mejora[_dato]
						if is_comprable(r.previo_id, r.previo_num, JUGADOR_IA, false){
							if r.liquido = idl_acido
								ia_medir_acido(ia_plantas(0))
							else{
								e = edificios_jugador_index[JUGADOR_IA, id_nucleo][0]
								for(k = array_length(r.plantillas) - 1; k >= 0; k--)
									r.plantillas[k].liquido = ia_grid_salada[# e.a, e.b] < ia_grid_dulce[# e.a, e.b] ? idl_agua_salada : idl_agua
							}
							if ia_pegado_fallo != ia_red_version and (_dato = IA_MEJORAR_ENRIQUECER or (ia_orden_fallos[ia_queue_mejorar * 100 + _dato] & 1) = 1){
								ia_plan_culpa = -1
								ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
								_obra = ia_crear_obra(r.plantillas, array_create(0, {a : 0, b : 0, rss : 0}), r.rss, r.extras)
								_obra.pegado = true
								ia_iniciar_plan(r, _obra, 0, 0, _tiles_usados)
								ia_plan.fase = IA_FASE_PEGAR
								#region Usar el hueco reservado junto a la refinería
									v = (_dato = IA_MEJORAR_ENRIQUECER) ? ia_hueco_reservado(id_planta_de_enriquecimiento) : undefined
									if not is_undefined(v){
										ia_plan.cands = [[0, r.plantillas[v[2]], v[0], v[1], v[0], v[1], array_create(0, 0)]]
										ia_plan.sitio = true
										ia_plan.fase = IA_FASE_PROBAR
									}
								#endregion
								exit
							}
							#region Ponerla cerca y llevarle el Uranio con desvíos
								_plantillas = array_create(0, null_plantilla)
								for(k = array_length(r.plantillas) - 1; k >= 0; k--)
									if _dato = IA_MEJORAR_ENRIQUECER or array_length(r.plantillas[k].reserva) = (ia_orden_fallos[ia_queue_mejorar * 100 + _dato] < IA_NUCLEAR_INTENTOS ? 2 : 1)
										array_push(_plantillas, r.plantillas[k])
								_total = array_create(0, 0)
								for(k = array_length(r.entradas) - 1; k >= 0; k--)
									array_push(_total, r.entradas[k][0])
								if ia_planear_tomas(r, _plantillas, r.rss, _total, ia_orden_fallos[ia_queue_mejorar * 100 + _dato], _tiles_usados, r.extras)
									exit
							#endregion
						}
						ia_cancelar_proyecto()
					#endregion
				}
				else if _dato = IA_MEJORAR_SILO{
					r = ia_receta_mejora[_dato]
					if is_comprable(r.previo_id, r.previo_num, JUGADOR_IA, false){
						#region Llevar los materiales al hueco reservado o a donde pasen juntos
							n = ia_orden_fallos[ia_queue_mejorar * 100 + IA_MEJORAR_SILO]
							v = (n < IA_NUCLEAR_INTENTOS or ((timer div IA_NUCLEAR_TURNO) & 1) = 1) ? ia_hueco_reservado(id_silo_de_misiles) : undefined
							_total = array_concat(array_create(0, 0), misiles_precio_id[MISIL_NUCLEAR])
							if not is_undefined(v)
								array_delete(_total, array_get_index(_total, idr_uranio_enriquecido), 1)
							if ia_planear_tomas(r, r.plantillas, -1, _total, n, _tiles_usados,, v)
								exit
						#endregion
					}
					ia_cancelar_proyecto()
				}
				else if _dato >= IA_POTENCIAR{
					#region Llevar un recurso que potencia edificios
						d = _dato - IA_POTENCIAR
						_potencia = ia_potenciables(d)
						_sueltas = array_filter(_potencia.cintas, function(p){
							return control.ia_grid_camino[# p.a, p.b] = 0
						})
						ds_grid_copy(ia_tiles_copia, _tiles_usados)
						_ok = false
						len = min(array_length(_potencia.edificios), IA_REABASTECER_INTENTOS)
						len_2 = array_length(_sueltas)
						len_3 = array_length(_potencia.cintas)
						for(i = 0; i < len and not _ok; i++){
							e = _potencia.edificios[i]
							_huella = get_size(e.a, e.b, e.dir, edificio_size[e.index])
							ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
							array_push(ia_build_queue, [-1, -1])
							#region Llevarlo con Mulas
								if ia_desbloqueado(id_puerto_de_carga) and array_length(drones_jugador_index[JUGADOR_IA, idd_mula]) > 0{
									p = undefined
									n = infinity
									for(j = array_length(ia_emisores) - 1; j >= 0; j--){
										if tag_camino_o_tunel[ia_emisores[j]]
											continue
										_lista = edificios_jugador_index[JUGADOR_IA, ia_emisores[j]]
										for(k = array_length(_lista) - 1; k >= 0; k--){
											_otro = _lista[k]
											if (array_length(_otro.outputs) > 0 and _otro.carga[d] < IA_RUTA_SOBRA) or ia_sale(_otro) != d or ia_distancia_celdas(_otro.a, _otro.b, e.a, e.b) >= n
												continue
											n = ia_distancia_celdas(_otro.a, _otro.b, e.a, e.b)
											p = [_otro.index, _otro.dir, _otro.a, _otro.b]
										}
									}
									if is_undefined(p) and array_length(ia_vetas[d]) > 0{
										f = ia_find_fuente([d], _tiles_usados, [e.a, e.b])
										if f.flag and not is_undefined(f.orig){
											ia_plan_fuentes[0] = [f.rss, f.ta, f.tb]
											p = f.orig
										}
									}
									_ok = not is_undefined(p) and ia_ruta_mula([d], p, [e.index, e.dir, e.a, e.b], _tiles_usados, true)
									if not _ok{
										array_resize(ia_build_queue, 1)
										ds_grid_copy(_tiles_usados, ia_tiles_copia)
										ia_version_cruzables = -1
									}
								}
							#endregion
							#region Tomarlo de la línea más cercana que lo lleva
								_cercanas = array_create(0, array_create(3, 0))
								for(j = 0; j < len_3; j++)
									array_push(_cercanas, [ia_distancia_celdas(e.a, e.b, _potencia.cintas[j].a, _potencia.cintas[j].b), _potencia.cintas[j].a, _potencia.cintas[j].b])
								array_sort(_cercanas, ia_comparar)
								_intentos = 0
								for(j = 0; j < len_2; j++)
									ia_grid_camino[# _sueltas[j].a, _sueltas[j].b] = 1 << d
								for(j = 0; j < len_3 and not _ok and _intentos < IA_TOMA_INTENTOS and _cercanas[j][0] <= (e.index = id_silo_de_misiles ? IA_SILO_DISTANCIA : IA_REABASTECER_DISTANCIA); j++)
									for(k = 0; k < 6 and not _ok and _intentos < IA_TOMA_INTENTOS; k++){
										p = next_to(_cercanas[j][1], _cercanas[j][2], k)
										if not ia_celda_libre(p[0], p[1], _tiles_usados) or ia_contacto_ajeno(p[0], p[1], d, _tiles_usados)
											continue
										ds_grid_clear(usable_grid_real, infinity)
										_camino = ia_camino_recurso(p[0], p[1], [d], usable_grid_real, 3, _tiles_usados)
										if not _camino.done
											continue
										_intentos++
										_ruta = ia_bfs(_camino.a, _camino.b, _huella, _tiles_usados, e.index = id_silo_de_misiles ? IA_BFS_MAX : IA_TOMA_CELDAS, d,, IA_PUENTE_EDIFICIOS)
										_ok = _ruta.done and ia_camino_atob(_camino.a, _camino.b, e.a, e.b, _ruta.bfs, _tiles_usados, d, IA_PUENTE_EDIFICIOS)
										ds_grid_destroy(_ruta.bfs)
										if not _ok{
											array_resize(ia_build_queue, 1)
											ds_grid_copy(_tiles_usados, ia_tiles_copia)
											ia_version_cruzables = -1
										}
									}
								for(j = 0; j < len_2; j++)
									ia_grid_camino[# _sueltas[j].a, _sueltas[j].b] = 0
								ia_version_destinos = -1
							#endregion
							if not _ok and array_length(ia_vetas[d]) > 0{
								#region Sacarlo con un taladro nuevo
									f = ia_find_fuente([d], _tiles_usados, [e.a, e.b])
									if f.flag and ia_distancia_celdas(f.a, f.b, e.a, e.b) <= IA_REABASTECER_DISTANCIA{
										ia_plan_fuentes[0] = [f.rss, f.ta, f.tb]
										_ruta = ia_bfs(f.a, f.b, _huella, _tiles_usados, IA_BFS_MAX, d)
										_ok = _ruta.done and ia_camino_atob(f.a, f.b, e.a, e.b, _ruta.bfs, _tiles_usados, d)
										ds_grid_destroy(_ruta.bfs)
									}
								#endregion
							}
							if not _ok{
								array_resize(ia_build_queue, 0)
								ds_grid_copy(_tiles_usados, ia_tiles_copia)
								ia_version_cruzables = -1
								array_push(ia_fallos_horno, IA_POTENCIA + d, e.a, e.b)
							}
						}
						if not _ok{
							ia_cancelar_proyecto()
							exit
						}
						ia_plan_culpa = -1
						ia_iniciar_plan({zonas : IA_ZONA_CARBON, liquido : -1, ore : -1}, ia_crear_obra(array_create(0, null_plantilla), array_create(0, {a : 0, b : 0, rss : 0}), d), e.a, e.b, _tiles_usados)
						ia_plan.fase = IA_FASE_ENERGIA
						ia_plan.pos = array_length(ia_plan.cola) - 1
					#endregion
				}
				else{
					#region Mejorar las cintas hasta donde convergen las rutas
						if ia_temporizador = 0{
							ia_mejorar_camino = ia_cuello_cintas().camino
							n = array_length(ia_mejorar_camino) div 2
							if not ia_sobra(edificio_precio_id[id_cinta_rapida], [n * equipo_precio_num[JUGADOR_IA][id_cinta_rapida, 0], n * equipo_precio_num[JUGADOR_IA][id_cinta_rapida, 1]], ia_meta().reserva){
								ia_cancelar_proyecto(false, true)
								exit
							}
						}
						_ok = false
						n = ia_red_version
						while array_length(ia_mejorar_camino) > 0{
							a = ia_mejorar_camino[0]
							b = ia_mejorar_camino[1]
							e = edificio_id[# a, b]
							_ok = (edificio_bool[# a, b] and e.jugador = JUGADOR_IA and tag_edificio_cinta[e.index] and not tag_edificio_cinta_veloz[e.index])
							if not _ok{
								array_delete(ia_mejorar_camino, 0, 2)
								continue
							}
							if construir(tag_edificio_cinta_reforzada[e.index] ? id_cinta_rapida_reforzada : id_cinta_rapida, e.dir, a, b, false, false, JUGADOR_IA) != null_edificio{
								array_delete(ia_mejorar_camino, 0, 2)
								ia_temporizador = 0
							}
							break
						}
						ia_red_version = n
						if _ok and ++ia_temporizador <= IA_TEMPORIZADOR div ia_dificultad.construir{
							ia_orden_tiempo = timer
							exit
						}
						ia_cancelar_proyecto(not _ok)
					#endregion
				}
			}
		}
		else if _construye{
			#region Respetar la reserva de la meta antes de empezar
				if ia_build_pos = 0 and array_length(ia_queue) > 0 and ia_queue[0][0] != ia_queue_defender and (ia_queue[0][0] != ia_queue_producir or ia_receta(ia_queue[0][1]).fabrica >= 0){
					_meta = ia_meta()
					_propia = array_equals(_meta.orden, ia_queue[0])
					if not _propia or ia_meta_orden = ia_queue[0][0] * 100 + ia_queue[0][1]{
						_total = array_create(rss_max, 0)
						for(i = array_length(ia_build_queue) - 1; i >= 0; i--){
							index = ia_build_queue[i][0]
							for(j = (index < 0) ? -1 : array_length(edificio_precio_id[index]) - 1; j >= 0; j--)
								_total[edificio_precio_id[index, j]] += equipo_precio_num[JUGADOR_IA][index, j]
						}
						_ok = true
						for(i = rss_max - 1; i >= 0 and _ok; i--)
							if _total[i] > 0{
								c = jugador_recursos[JUGADOR_IA, i] - _total[i]
								_ok = _propia ? c >= 0 or i = idr_cobre or i = idr_hierro : _meta.reserva[i] = 0 or c >= _meta.reserva[i]
							}
						if not _ok{
							if _propia
								ia_meta_precio = _total
							ia_cancelar_proyecto(false, true)
							exit
						}
					}
				}
			#endregion
			temp_complex = ia_build_queue[ia_build_pos]
			index = temp_complex[0]
			if index < 0{
				if index = -1
					ia_build_rss = temp_complex[1]
				else if index = -2{
					#region Terminar si el taladro ya quedó conectado
						a = temp_complex[2]
						b = temp_complex[3]
						if a >= 0 and b >= 0 and a < xsize and b < ysize and edificio_bool[# a, b]{
							e = edificio_id[# a, b]
							if e.jugador = JUGADOR_IA and e.index = id_taladro
								for(i = array_length(e.outputs) - 1; i >= 0; i--){
									_otro = e.outputs[i]
									if _otro.jugador != JUGADOR_IA
										continue
									if _otro.index = id_nucleo or ((tag_edificio_cinta[_otro.index] or _otro.index = id_enrutador) and ia_grid_camino[# _otro.a, _otro.b] & (1 << temp_complex[1]) and _otro.carga_total < edificio_carga_max[_otro.index] and array_length(ia_seguir_linea(_otro.a, _otro.b, IA_ENRUTADORES_MAX)) > 0){
										ia_cancelar_proyecto(true)
										exit
									}
								}
						}
					#endregion
				}
				else if index = -3{
					#region Marcar que la línea lleva otro recurso
						a = temp_complex[2]
						b = temp_complex[3]
						repeat(xsize * ysize){
							if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
								break
							e = edificio_id[# a, b]
							if e.jugador != JUGADOR_IA or (not tag_edificio_cinta[e.index] and not tag_edificio_desvio[e.index] and not tag_edificio_tunel[e.index] and not ia_pegado(e)) or ia_grid_camino[# a, b] & (1 << temp_complex[1])
								break
							ia_grid_camino[# a, b] += 1 << temp_complex[1]
							p = ia_avanzar(e)
							a = p[0]
							b = p[1]
						}
					#endregion
				}
				else if index = -5{
					#region Dar la ruta a un puerto
						e = edificio_id[# temp_complex[2], temp_complex[3]]
						_receptor = edificio_id[# temp_complex[4], temp_complex[5]]
						_otro = edificio_id[# temp_complex[6], temp_complex[7]]
						if e.jugador = JUGADOR_IA and _receptor.jugador = JUGADOR_IA and _otro.jugador = JUGADOR_IA and _otro.index = id_puerto_de_carga{
							array_push(_otro.instruccion, [temp_complex[1], e.a, e.b, _receptor.a, _receptor.b])
							array_push(ia_rutas_mula, [temp_complex[1], e.a, e.b, _receptor.a, _receptor.b, _otro.a, _otro.b])
						}
					#endregion
				}
				else if index = -6{
					#region Reservar el hueco de la planta de enriquecimiento
						v = get_size(temp_complex[2], temp_complex[3], temp_complex[1], edificio_size[id_planta_de_enriquecimiento])
						for(i = array_length(v) - 2; i >= 0; i -= 2)
							if not ia_reservado[# v[i], v[i + 1]]{
								ia_reservado[# v[i], v[i + 1]] = true
								ia_suelo[# v[i], v[i + 1]] += IA_SUELO_RESERVA
							}
					#endregion
				}
				else if index = -4{
					e = edificio_id[# temp_complex[2], temp_complex[3]]
					if e.index = id_refineria_de_petroleo and e.jugador = JUGADOR_IA
						set_edificio(e.mode, temp_complex[1], e)
				}
				if ++ia_build_pos = array_length(ia_build_queue)
					ia_cancelar_proyecto(true)
				exit
			}
			a = temp_complex[2]
			b = temp_complex[3]
			if not ia_pieza_posible(temp_complex){
				ia_cancelar_proyecto()
				exit
			}
			if not ia_desbloqueado(index) and not ia_investigar(index)
				exit
			#region Guardar la reserva de cobre
				i = array_get_index(edificio_precio_id[index], idr_cobre)
				if i >= 0 and (array_length(ia_queue) = 0 or ia_queue[0][0] != ia_queue_producir or ia_queue[0][1] != idr_cobre) and jugador_recursos[JUGADOR_IA, idr_cobre] - equipo_precio_num[JUGADOR_IA][index, i] < IA_RESERVA_COBRE
					exit
			#endregion
			#region Respetar la reserva de la meta en las líneas de extracción
				if array_length(ia_queue) > 0 and ia_queue[0][0] = ia_queue_producir and ia_receta(ia_queue[0][1]).fabrica < 0{
					_meta = ia_meta()
					if not array_equals(_meta.orden, ia_queue[0]) and not ia_sobra(edificio_precio_id[index], equipo_precio_num[JUGADOR_IA][index], _meta.reserva)
						exit
				}
			#endregion
			if is_comprable(edificio_precio_id[index], equipo_precio_num[JUGADOR_IA][index], JUGADOR_IA, false){
				edificio = ia_construir(index, temp_complex[1], a, b, (tag_edificio_tuberia[index] and array_length(temp_complex) > 4) ? temp_complex[4] : idl_agua)
				if edificio != null_edificio{
					ia_red_version++
					if index = id_selector
						set_edificio(true, temp_complex[4], edificio)
					else if index = id_overflow
						set_edificio(temp_complex[4], edificio.select, edificio)
					else if index = id_silo_de_misiles
						set_edificio(false, temp_complex[4], edificio)
					else if index = id_planta_quimica
						set_edificio(edificio.mode, temp_complex[4], edificio)
					else if index = id_enrutador and array_length(temp_complex) > 4
						ia_grid_camino[# a, b] = 1 << temp_complex[4]
					else if (tag_edificio_cinta[index] or tag_edificio_tunel[index]) and array_length(temp_complex) = 4
						ia_grid_camino[# a, b] = (ia_build_rss < 0) ? 0 : 1 << ia_build_rss
					else if tag_edificio_fabrica_drones[index]{
						set_edificio(true, temp_complex[4], edificio)
						if tag_dron_marino[temp_complex[4]]{
							ds_grid_clear(_tiles_usados, false)
							ia_reservar_camino(campo_de_equipo(JUGADOR_IA, true), edificio.array_real[3], edificio.array_real[4], _tiles_usados)
						}
						else if not dron_aereo[temp_complex[4]]{
							#region Reservar la salida hasta el spawn
							_campo = campo_orden(JUGADOR_IA, false, spawn_x, spawn_y)
							_borde = get_arround(a, b, temp_complex[1], edificio_size[index])
							len = array_length(_borde)
							for(i = 0; i < len; i += 2){
								aa = _borde[i]
								bb = _borde[i + 1]
								if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and _campo.dis[# aa, bb] < _dis{
									_dis = _campo.dis[# aa, bb]
									_salida = [aa, bb]
								}
							}
							if not is_undefined(_salida){
								ds_grid_clear(_tiles_usados, false)
								ia_reservar_camino(_campo, _salida[0], _salida[1], _tiles_usados)
							}
							campo_soltar(_campo)
							#endregion
						}
					}
					ia_orden_tiempo = timer
					if ++ia_build_pos = array_length(ia_build_queue)
						ia_cancelar_proyecto(true)
					ia_marcar_construido(a, b)
					if index = id_planta_de_enriquecimiento or index = id_silo_de_misiles{
						#region Quitar la reserva de su hueco
							v = get_size(a, b, temp_complex[1], edificio_size[index])
							for(i = array_length(v) - 2; i >= 0; i -= 2)
								if ia_reservado[# v[i], v[i + 1]]{
									ia_reservado[# v[i], v[i + 1]] = false
									ia_suelo[# v[i], v[i + 1]] -= IA_SUELO_RESERVA
								}
						#endregion
					}
				}
			}
		}
	}
}