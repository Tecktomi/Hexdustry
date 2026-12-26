function ia_continuar_plan(){
	with control{
		var a, b, i, m, q, r, v, _lista, p = ia_plan
		ia_zonas = p.receta.zonas
		ia_medir_bloqueo()
		ia_build_queue = p.cola
		var _fallo = false
		if p.fase = IA_FASE_BUSCAR and not is_undefined(p.obra.tomas){
			#region Medir lo que falta desde cada celda hasta las tomas de un material
				if p.pos = 0 and not p.prueba.activa
					ds_grid_clear(ia_grid_tomas, 0)
				ds_grid_clear(ia_grid_contorno, 0)
				v = array_create(0, 0)
				_lista = p.obra.tomas[p.pos]
				var len_lista = array_length(_lista)
				for(i = 0; i < len_lista; i++)
					if ia_distancia_celdas(p.ma, p.mb, _lista[i].a, _lista[i].b) <= IA_TOMA_DISTANCIA
						array_push(v, _lista[i].a, _lista[i].b)
				r = ia_bfs(p.ma, p.mb, v, ia_tiles_plan, IA_TOMA_CELDAS, p.obra.fuentes[p.pos].rss,, IA_PUENTE_EDIFICIOS, true, p.prueba)
				if is_undefined(r){
					p.cola = ia_build_queue
					ia_build_queue = array_create(0, array_create(0, 0))
					exit
				}
				ds_grid_add_grid_region(ia_grid_tomas, r.bfs, 0, 0, xsize - 1, ysize - 1, 0, 0)
			#endregion
			if ++p.pos = array_length(p.obra.tomas){
				#region Elegir los mejores sitios
					_lista = array_create(0, array_create(4, 0))
					r = campo_de_equipo(JUGADOR_IA, false).dis
					var len_a = min(xsize - 1, p.ma + IA_TOMA_DISTANCIA), len_b = min(ysize - 1, p.mb + IA_TOMA_DISTANCIA)
					for(a = max(0, p.ma - IA_TOMA_DISTANCIA); a <= len_a; a++)
						for(b = max(0, p.mb - IA_TOMA_DISTANCIA); b <= len_b; b++)
							if not is_infinity(ia_grid_tomas[# a, b]) and not is_infinity(r[# a, b])
								for(m = 0; m < 2; m++)
									if ia_solido_libre(a, b, m, edificio_size[id_fabrica_de_drones], ia_tiles_plan)
										array_push(_lista, [ia_grid_tomas[# a, b], a, b, m])
					p.cands = ia_evaluar_anclas(_lista, p.obra, ia_tiles_plan)
				#endregion
				p.pos = 0
				p.sitio = true
				p.fase = IA_FASE_PROBAR
				_fallo = (array_length(p.cands) = 0)
			}
		}
		else if p.fase = IA_FASE_BUSCAR{
			p.cands = p.sitio ? ia_buscar_sitio(p.obra, p.ma, p.mb, ia_tiles_plan) : ia_industria(p.obra, p.ma, p.mb, ia_tiles_plan)
			p.pos = 0
			if array_length(p.cands) > 0
				p.fase = IA_FASE_PROBAR
			else{
				_fallo = p.sitio
				p.sitio = true
			}
		}
		else if p.fase = IA_FASE_PROBAR{
			r = ia_probar_candidato(p.cands[p.pos], p.obra, ia_tiles_plan, p.prueba)
			if r{
				p.fase = IA_FASE_ENERGIA
				p.pos = array_length(ia_build_queue) - 1
			}
			else if p.prueba.paso < 0 and ++p.pos >= array_length(p.cands){
				_fallo = p.sitio
				p.sitio = true
				p.fase = IA_FASE_BUSCAR
			}
		}
		else{
			p.pos = ia_siguiente_consumo(p.pos)
			if p.pos >= 0{
				q = ia_build_queue[p.pos]
				r = ia_plan_energia(q[0], q[1], q[2], q[3], ia_tiles_plan, false, p)
				if is_undefined(r){
					p.cola = ia_build_queue
					ia_build_queue = array_create(0, array_create(0, 0))
					exit
				}
				p.pos--
				if not r{
					ia_plan_culpa = -1
					_fallo = true
				}
			}
			if p.pos < 0 and not _fallo{
				ia_plan = undefined
				exit
			}
		}
		if _fallo{
			ia_recordar_fallo()
			ia_fallar_receta(p.receta, p.recuerdos)
			exit
		}
		p.cola = ia_build_queue
		ia_build_queue = array_create(0, array_create(0, 0))
	}
}
