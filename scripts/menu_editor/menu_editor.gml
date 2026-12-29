function menu_editor(){
	with control{
		var a = 0, b = 0, len = 0, c = 0, aa = 0, bb = 0, _jugador = 0, xmouse = 0, ymouse = 0, mx = 0, my = 0, xpos = 110, size = 0, pos = 150, i = 0, ypos = 120
		var prev_objetivo = 0, width = 0, ypos_2 = 0, j = 0, maxi = 6, target_id = 0, dir = 0, bmod = 0, counter = 0, temp_sprite = 0, offset = 0, _visibles = 0
		var _paso = 0, _yb = 0, outside = false, _bool = false, flag = true, temp_text = "", chunk = array_create(0, null_edificio)
		var temp_complex_mouse = array_create(0, 0), temp_complex = array_create(0, 0), ore_names = array_create(0, "")
		var temp_array_array = array_create(0, array_create(0, 0)), temp_queue = array_create(0, 0), temp_list = array_create(0, 0), edificio = null_edificio
		var _mision = null_mision, nucleo_viejo = null_edificio, temp_nucleo = null_edificio
		dibujar_fondo()
		dibujar_edificios()
		draw_set_halign(fa_left)
		draw_sprite_stretched(spr_vineta, 0, 0, 0, room_width, room_height)
		draw_boton_text_counter = 0
		if deslizante_id != -1 and not mouse_check_button(mb_left)
			deslizante_id = -1
		for(a = min_chunka; a < max_chunka; a++)
			for(b = min_chunkb; b < max_chunkb; b++){
				chunk = chunk_edificios_draw[# a, b]
				len = array_length(chunk)
				for(c = 0; c < len; c++){
					edificio = chunk[c]
					_jugador = edificio.jugador
					if _jugador != 2
						draw_edificio_borde(edificio, EQUIPO_COLOR[_jugador])
				}
			}
		xmouse = (mouse_x + camx) / zoom
		ymouse = (mouse_y + camy) / zoom
		temp_complex_mouse = xytoab(xmouse, ymouse)
		mx = temp_complex_mouse[0]
		my = temp_complex_mouse[1]
		if mx < 0 or my < 0 or mx >= xsize or my >= ysize{
			outside = true
			mx = clamp(mx, 0, xsize - 1)
			my = clamp(my, 0, ysize - 1)
		}
		//Editor de objetivos
		if editor_menu = 1 and not mision_choosing_coord{
			draw_boton_text_counter = 0
			draw_set_color(ui_fondo)
			draw_rectangle(100, 100, room_width - 100, room_height - 100, false)
			draw_set_color(ui_borde)
			draw_rectangle(100, 100, room_width - 100, room_height - 100, true)
			draw_set_color(ui_texto)
			if draw_boton_volver(110, 110, L.volver){
				mision_actual = -1
				get_keyboard_string = -1
				editor_menu = 0
			}
			xpos += text_x + 20
			if draw_boton(xpos, 110, L.editor_configuracion, mision_actual = -1 ? ui_azul : ui_verde){
				mision_actual = -1
				get_keyboard_string = -1
			}
			xpos += text_x + 20
			if draw_boton(xpos, 110, L.editor_edificios_disponibles, mision_actual = -2 ? ui_azul : ui_verde){
				mision_actual = -2
				get_keyboard_string = -1
			}
			size = array_length(misiones)
			scroll(120, pos, size, DEVISE ? 15 : 7, DEVISE ? 30 : 50, scroll_editor_misiones, {xpos : 140, ypos : pos})
			if draw_boton(140, 600, L.editor_nuevo_objetivo, ui_verde){
				_mision = def_mision($"{L.editor_objetivo} {size}")
				array_push(misiones, _mision)
				mision_actual = size
				if save_file != ""
					save_escenario_buffer($"Scenarios/{save_file}.txt")
			}
			draw_set_color(ui_fondo)
			draw_rectangle(room_width / 2, 110, room_width - 110, room_height - 110, false)
			draw_set_color(ui_borde)
			draw_rectangle(room_width / 2, 110, room_width - 110, room_height - 110, true)
			draw_set_color(ui_texto)
			//Editar Objetivo
			if mision_actual >= 0{
				i = mision_actual
				mision = misiones[i]
				xpos = draw_text_xpos(room_width / 2 + 20, ypos, L.editor_nuevo_objetivo + ": ")
				mision.nombre = draw_boton_text(xpos, ypos, mision.nombre, false)
				xpos = room_width / 2 + 40
				ypos = 150
				xpos = draw_text_xpos(xpos, ypos, $"{L.editor_objetivo}: ")
				//Objetivo
				prev_objetivo = mision.objetivo
				mision.objetivo = scroll_list_begin(xpos, ypos, mision.objetivo, objetivos_nombre)
				if mision.objetivo != prev_objetivo{
					mision.target_id = 0
					mision.target_num = 0
				}
				xpos += text_x
				//Cantidad
				if not tag_mision_continuar[mision.objetivo]{
					xpos = draw_text_xpos(xpos, ypos, " ")
					mision.target_num = draw_boton_text(xpos, ypos, mision.target_num, true)
					xpos += text_x
				}
				//Conseguir recurso / Tener almacenado
				if tag_mision_recurso[mision.objetivo]{
					xpos = draw_text_xpos(xpos, ypos, $" {L.editor_de} ")
					mision.target_id = scroll_list_begin(xpos, ypos, mision.target_id, recurso_nombre,, 10)
				}
				//Construir / Tener construido
				else if tag_mision_edificio[mision.objetivo]{
					xpos = draw_text_xpos(xpos, ypos, " ")
					mision.target_id = scroll_list_begin(xpos, ypos, mision.target_id, edificio_nombre,, 10)
				}
				//Sobrevivir oleadas
				else if mision.objetivo = idm_sobrevivir_oleadas
					draw_text(xpos, ypos, $" {L.mision_enemigos}")
				xpos = room_width / 2 + 40
				ypos = 180
				xpos = draw_text_xpos(xpos, ypos, L.editor_cronometro)
				_bool = draw_toggle(xpos + 10, ypos, mision.tiempo_edit)
				if mision.tiempo_edit != _bool{
					mision.tiempo_edit = _bool
					if mision.tiempo > 0
						mision.tiempo = 0
					else
						mision.tiempo = 1
				}
				if mision.tiempo_edit{
					xpos = room_width / 2 + 70
					ypos += text_y * 1.2
					xpos = draw_text_xpos(xpos, ypos, $"{L.editor_luego_de} ")
					mision.tiempo = draw_boton_text(xpos, ypos, mision.tiempo)
					xpos = 20 + draw_text_xpos(xpos + text_x, ypos, L.editor_segundos)
					if draw_boton(xpos, ypos, mision.tiempo_victoria ? L.win_victoria : L.win_derrota)
						mision.tiempo_victoria = not mision.tiempo_victoria
					xpos = room_width / 2 + 70
					ypos += text_y * 1.2
					xpos = draw_text_xpos(xpos, ypos, L.editor_mostrar)
					mision.tiempo_show = draw_toggle(xpos + 10, ypos, mision.tiempo_show)
				}
				ypos += text_y * 1.2
				for(b = 0; b < array_length(mision.texto); b++){
					if draw_sprite_boton(spr_basura,, room_width / 2 + 60, ypos){
						array_delete(mision.texto, b, 1)
						ypos += text_y * 1.2
						continue
					}
					temp_text = string(draw_boton_text(room_width / 2 + 80, ypos, mision.texto[b, idioma], false,, false,, 350))
					if mision.texto[b, idioma] != temp_text
						array_set(mision.texto[b], idioma, temp_text)
					ypos += text_y * 1.2
				}
				ypos += 10
				if draw_boton(room_width / 2 + 40, ypos, L.editor_add_text, ui_azul)
					array_push(mision.texto, array_create(IDIOMAS, ""))
				ypos += text_y + 10
				xpos = draw_text_xpos(room_width / 2 + 40, ypos, L.editor_cambiar_oleadas)
				mision.switch_oleadas = draw_toggle(xpos + 10, ypos, mision.switch_oleadas)
				ypos += text_y * 1.2
				xpos = draw_text_xpos(room_width / 2 + 40, ypos, L.editor_mover_camara)
				_bool = draw_toggle(xpos + 10, ypos, mision.camera_move)
				if mision.camera_move != _bool{
					mision.camera_move = _bool
					if mision.camera_move{
						mision_choosing_coord = true
						mision_choosing_coord_i = i
						mision_choosing_coord_tipo = 1
					}
				}
				if mision.camera_move{
					xpos = room_width / 2 + 80
					ypos += text_y * 1.2
					xpos = draw_text_xpos(xpos, ypos, $"{L.editor_mover_a} ")
					mision.camera_x = draw_boton_text(xpos, ypos, mision.camera_x)
					xpos = draw_text_xpos(xpos+ text_x, ypos, ", ")
					mision.camera_y = draw_boton_text(xpos, ypos, mision.camera_y)
				}
				ypos += text_y * 1.2
				if draw_boton(room_width / 2 + 40, ypos, L.editor_marcar_tiles){
					mision_choosing_coord = true
					mision_choosing_coord_i = i
					mision_choosing_coord_tipo = 2
				}
				if draw_boton(room_width / 2 + 10, room_height - 140, L.editor_eliminar_objetivo, ui_rojo){
					array_delete(misiones, i, 1)
					mision_actual = -1
					deslizante[0] = 0
				}
			}
			//Opciones generales
			else if mision_actual = -1{
				ypos = 120
				if draw_boton(room_width / 2 + 20, 120, oleadas ? L.editor_desactivar_oleadas : L.editor_activar_oleadas)
					oleadas = not oleadas
				ypos += 40
				if oleadas{
					xpos = room_width / 2 + 40
					xpos = draw_text_xpos(xpos, ypos, $"{L.editor_primera_ronda}: ")
					oleadas_tiempo_primera = draw_boton_text(xpos, ypos, oleadas_tiempo_primera)
					xpos = room_width / 2 + 40
					ypos += text_y
					xpos = draw_text_xpos(xpos, ypos, $"{L.editor_siguiente_ronda}: ")
					oleadas_tiempo = draw_boton_text(xpos, ypos, oleadas_tiempo)
				}
				if array_length(misiones) > 0{
					xpos = room_width / 2 + 40
					ypos += 20
					xpos = draw_text_xpos(xpos, ypos, $"{L.editor_texto_victoria}: ")
					mision_texto_victoria = draw_boton_text(xpos, ypos, mision_texto_victoria, false)
				}
				xpos = room_width / 2 + 40
				ypos += 20
				xpos = draw_text_xpos(xpos, ypos, $"{L.editor_multiplicador_vida}: ")
				multiplicador_vida_enemigos = draw_boton_text(xpos, ypos, multiplicador_vida_enemigos, true)
				draw_text_xpos(xpos + text_x, ypos, "%")
				ypos += 20
				ypos = draw_text_ypos(room_width / 2 + 20, ypos, L.editor_carga_inicial)
				xpos = room_width / 2 + 40
				ypos_2 = ypos
				for(a = 0; a < rss_max; a++){
					ypos_2 = draw_text_ypos(xpos, ypos_2, recurso_nombre[rss_sort[a]])
					width = max(width, string_width(recurso_nombre[rss_sort[a]]))
				}
				xpos = room_width / 2 + 60 + width
				ypos_2 = ypos
				for(a = 0; a < rss_max; a++){
					carga_inicial[rss_sort[a]] = draw_boton_text(xpos, ypos_2, carga_inicial[rss_sort[a]])
					ypos_2 += text_y
				}
			}
			//Editar edificios iniciales
			else if mision_actual = -2{
				xpos = room_width / 2 + 40
				ypos = 140
				b = 0
				for(a = 0; a < edificio_max; a++)
					if tag_edificio_construible[a]{
						if not mision_edificios[a]
							draw_set_color(ui_boton_rojo)
						else if edificio_tecnologia[jugador, a]
							draw_set_color(ui_boton_verde)
						else
							draw_set_color(ui_color_lava)
						draw_circle(xpos, ypos, 22, false)
						draw_set_color(ui_fondo)
						draw_circle(xpos, ypos, 22, true)
						if draw_sprite_boton(edificio_sprite[a],, xpos - 18, ypos - 18, 36, 36){
							if not mision_edificios[a]{
								mision_edificios[a] = true
								for(b = 0; b < EQUIPOS; b++){
									array_set(edificio_tecnologia[b], a, true)
									array_set(edificio_tecnologia_desbloqueable[b], a, false)
								}
							}
							else if edificio_tecnologia[jugador, a]{
								mision_edificios[a] = true
								for(b = 0; b < EQUIPOS; b++){
									array_set(edificio_tecnologia[b], a, false)
									array_set(edificio_tecnologia_desbloqueable[b], a, true)
								}
							}
							else{
								mision_edificios[a] = false
								for(b = 0; b < EQUIPOS; b++){
									array_set(edificio_tecnologia[b], a, false)
									array_set(edificio_tecnologia_desbloqueable[b], a, false)
								}
							}
						}
						ypos += 50
						if (++b mod 10) = 0{
							ypos = 140
							xpos += 60
						}
					}
			}
			scroll_list_end()
			update_cursor()
			exit
		}
		//Editar Mapa
		else if editor_menu = 2{
			draw_set_color(ui_fondo)
			draw_rectangle(100, 100, room_width - 100, room_height - 100, false)
			draw_set_color(ui_borde)
			draw_rectangle(100, 100, room_width - 100, room_height - 100, true)
			draw_set_color(ui_texto)
			if draw_boton_volver(110, 110, L.volver){
				mision_actual = -1
				get_keyboard_string = -1
				editor_menu = 0
			}
			if draw_boton(110, 180, L.editor_generar_terreno, ui_azul){
				generar_mapa(editor_seed, editor_instrucciones)
				mapa_editado = true
			}
			xpos = 120
			ypos = 220
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_seed}: ")
			editor_seed = draw_boton_text(xpos, ypos, editor_seed)
			xpos = 120
			ypos += text_y
			size = array_length(editor_instrucciones)
			for(j = 0; j < ore_max; j++)
				array_push(ore_names, recurso_nombre[ore_recurso[j]])
			scroll(110, ypos, size, DEVISE ? 18 : 6, editor_item_size, scroll_editor_instrucciones, {xpos : xpos, ypos : ypos, ore_names : ore_names, terreno_filtro : array_concat([L.editor_cualquiera], terreno_nombre)})
			xpos = 120
			ypos += editor_item_size * min(DEVISE ? 18 : 6, size)
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_add} ")
			a = scroll_list_begin(xpos, ypos, 0, ["...", L.editor_aplanar, L.editor_manchas, L.editor_borde, L.editor_ruido, L.editor_menas, "PERLIN", L.editor_del_islas, L.editor_contorno, L.editor_automata, L.editor_borrar_menas, L.editor_rellenar, L.editor_nucleo, L.editor_apertura, L.editor_cierre])
			if a > 0{
				temp_array_array = [
					[a - 1, idt_pasto, 0, 0, -1, 0],
					[a - 1, idt_piedra, 50, 5, -1, 0],
					[a - 1, idt_agua_profunda, 0, idt_agua, idt_piedra, 0],
					[a - 1, 0, idt_piedra_cuprica, 3, idt_piedra, 0],
					[a - 1, ido_cobre, 10, 3, -1, true],
					[a - 1, idt_agua_profunda, 0, 30, idt_pasto, 0],
					[a - 1, idt_agua_profunda, idt_pasto, 25, -1, 0],
					[a - 1, idt_agua_profunda, 0, 25, idt_pasto, 0],
					[a - 1, idt_pared_de_piedra, 3, 5, -1, 0],
					[a - 1, 0, 0, 0, -1, 0],
					[a - 1, idt_agua, idt_agua_profunda, 0, -1, 0],
					[a - 1, 15, 5, 10, -1, 0],
					[a - 1, idt_pasto, idt_agua_salada_profunda, 1, -1, 0],
					[a - 1, idt_pasto, 0, 1, -1, 0]]
				array_push(editor_instrucciones, temp_array_array[a - 1])
			}
			draw_set_color(ui_texto)
			xpos = room_width / 2 + 20
			ypos = 120
			draw_text(xpos, ypos, L.editor_size_map)
			xpos += 20
			ypos += text_y
			editor_prev_xsize = round(draw_deslizante(xpos, xpos + 100, ypos + 10, editor_prev_xsize, 32, 256, 0))
			editor_prev_xsize = real(draw_boton_text(xpos + 110, ypos, editor_prev_xsize, true))
			if editor_prev_xsize < 32 or editor_prev_xsize > 256{
				draw_set_color(ui_boton_rojo)
				draw_set_alpha(0.5)
				draw_rectangle(xpos + 110, ypos, xpos + 110 + text_x, ypos + text_y, false)
				draw_set_color(ui_texto)
				draw_set_alpha(1)
			}
			ypos += text_y
			editor_prev_ysize = round(draw_deslizante(xpos, xpos + 100, ypos + 10, editor_prev_ysize, 64, 512, 1))
			editor_prev_ysize = real(draw_boton_text(xpos + 110, ypos, editor_prev_ysize, true))
			if editor_prev_ysize < 64 or editor_prev_ysize > 512{
				draw_set_color(ui_boton_rojo)
				draw_set_alpha(0.5)
				draw_rectangle(xpos + 110, ypos, xpos + 110 + text_x, ypos + text_y, false)
				draw_set_color(ui_texto)
				draw_set_alpha(1)
			}
			if (xsize != editor_prev_xsize or ysize != editor_prev_ysize) and not mouse_check_button(mb_left) and get_keyboard_string = -1 and editor_prev_xsize >= 32 and editor_prev_xsize <= 256 and editor_prev_ysize >= 64 and editor_prev_ysize <= 512{
				xsize = editor_prev_xsize
				ysize = editor_prev_ysize
				set_grid_size()
			}
			scroll_list_end()
			update_cursor()
			exit
		}
		//Click en mapa
		if mouse_x > editor_panel_ancho and not outside{
			if mision_choosing_coord{
				draw_set_halign(fa_center)
				draw_text((room_width + editor_panel_ancho) / 2, 100, $"{L.editor_clic} {L.editor_mover_camara}")
				draw_set_halign(fa_left)
				if mouse_check_button_pressed(mb_left){
					_mision = misiones[mision_choosing_coord_i]
					if mision_choosing_coord_tipo = 1{
						temp_complex = abtoxy(mx, my)
						_mision.camera_x = temp_complex[0]
						_mision.camera_y = temp_complex[1]
						mision_choosing_coord = false
					}
					else if mision_choosing_coord_tipo = 2{
						for(a = array_length(_mision.tiles) - 1; a >= 0; a -= 2)
							if mx = _mision.tiles[a - 1] and my = _mision.tiles[a]{
								swap_pop(_mision.tiles, a)
								swap_pop(_mision.tiles, a - 1)
								flag = false
								break
							}
						if flag
							array_push(_mision.tiles, mx, my)
					}
				}
				if mouse_check_button_pressed(mb_right)
					mision_choosing_coord = false
			}
			//Barril de Pintura
			if keyboard_check(vk_lcontrol) and editor_herramienta = 0 and build_index >= 0 and build_index < terreno_max{
				if mouse_check_button_pressed(mb_left)
					//Aplicar cambio
					if mx = last_mx and my = last_my{
						last_mx = -1
						last_my = -1
						len = array_length(build_list)
						for(i = 0; i < len;){
							aa = build_list[i++]
							bb = build_list[i++]
							terreno[# aa, bb] = build_index
						}
						clear_olas()
					}
					//Calcular tarro de pintura
					else{
						build_list = array_create(0, 0)
						last_mx = mx
						last_my = my
						mouse_clear(mb_left)
						ds_grid_clear(usable_grid_bool, false)
						usable_grid_bool[# mx, my] = true
						array_push(temp_queue, mx, my, -1)
						target_id = terreno[# mx, my]
						for(counter = 0; counter < array_length(temp_queue);){
							a = temp_queue[counter++]
							b = temp_queue[counter++]
							dir = temp_queue[counter++] + 5
							bmod = b & 1
							array_push(build_list, a, b)
							for(i = 0; i < maxi; i++){
								j = (dir + i) mod 6
								aa = a + DESFACE_A[bmod, j]
								bb = b + DESFACE_B[bmod, j]
								if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
									continue
								if not usable_grid_bool[# aa, bb]{
									usable_grid_bool[# aa, bb] = true
									if terreno[# aa, bb] = target_id
										array_push(temp_queue, aa, bb, j)
								}
							}
							maxi = 3
						}
					}
				if mx = last_mx and my = last_my{
					temp_sprite = terreno_sprite[build_index]
					len = array_length(build_list)
					for(i = 0; i < len;){
						a = build_list[i++]
						b = build_list[i++]
						draw_sprite_off(temp_sprite, 0, pre_abtox[# a + 1, b + 1], pre_abtoy[# a + 1, b + 1],,,,, 0.5)
					}
					draw_text_background(mouse_x, mouse_y + 20, L.editor_clic_aplicar)
				}
			}
			//Lapiz
			else{
				//Spawn point
				if editor_herramienta = 1{
					draw_set_color(ui_boton_rojo)
					temp_complex = abtoxy(mx, my)
					draw_circle_off(temp_complex[0], temp_complex[1], 200, true)
					if mouse_check_button_pressed(mb_left){
						mouse_clear(mb_left)
						spawn_x = mx
						spawn_y = my
						editor_herramienta = 0
					}
				}
				//Base
				else if editor_herramienta = 2{
					temp_complex = abtoxy(mx, my)
					draw_sprite_off(spr_base, 0, temp_complex[0], temp_complex[1],,,,, 0.5)
					if mouse_check_button_pressed(mb_left) and check_colision(mx, my, id_nucleo, 0){
						mouse_clear(mb_left)
						nucleo_viejo = nucleos[2]
						temp_nucleo = add_edificio(id_nucleo, 0, mx, my, 2)
						if nucleo_viejo != null_edificio
							delete_edificio(nucleo_viejo, false)
						nucleos[2] = temp_nucleo
						editor_herramienta = 0
					}
				}
				//Terreno
				else if (build_index >= 0 and build_index < terreno_max + ore_max) or editor_herramienta = 3{
					if mouse_wheel_up() and build_size < 5
						build_size++
					if mouse_wheel_down() and build_size > 1
						build_size--
					temp_list = get_size(mx, my, 0, build_size)
					len = array_length(temp_list)
					for(i = 0; i < len;){
						a = temp_list[i++]
						b = temp_list[i++]
						if a < 0 or b < 0 or a >= xsize or b >= ysize
							continue
						aa = pre_abtox[# a + 1, b + 1]
						bb = pre_abtoy[# a + 1, b + 1]
						//Eliminar minerales
						if editor_herramienta = 3{
							draw_sprite_off(spr_rojo, 0, aa, bb,,,,, 0.5)
							if mouse_check_button(mb_left){
								ds_grid_set(ore, a, b, -1)
								ds_grid_set(ore_amount, a, b, 0)
								update_background(a, b)
							}
						}
						if build_index >= 0{
							offset = 0
							//Terrenos
							if build_index < terreno_max{
								draw_sprite_off(terreno_sprite[build_index], 0, aa, bb,,,,, 0.5)
								if mouse_check_button(mb_left) and not build_ignore[terreno[# a, b]]
									set_terreno(a, b, build_index)
							}
							//Minerales
							else if build_index < terreno_max + ore_max{
								offset += terreno_max
								draw_sprite_off(ore_sprite[build_index - offset], 0, aa, bb,,,,, 0.5)
								if mouse_check_button_pressed(mb_left) and ore[# a, b] = build_index - offset{
									ds_grid_add(ore_amount, a, b, floor(random_range(0.3, 1) * ore_size[build_index - offset]))
									update_background(a, b)
								}
								else if mouse_check_button(mb_left) and ore[# a, b] != build_index - offset and terreno_caminable[terreno[# a, b]]{
									ds_grid_set(ore, a, b, build_index - offset)
									ds_grid_set(ore_amount, a, b, floor(random_range(0.3, 1) * ore_size[build_index - offset]))
									update_background(a, b)
								}
							}
						}
					}
				}
				temp_text = terreno_nombre[terreno[# mx, my]]
				if ore[# mx, my] >= 0
					temp_text += $"\n{texto_recurso(ore_recurso[ore[# mx, my]])}: {ore_amount[# mx, my]}"
				if edificio_bool[# mx, my]
					temp_text += $"\n{edificio_nombre[edificio_id[# mx, my].index]}"
				draw_text_background(editor_panel_ancho, 0, temp_text)
			}
			//Borrar edificio
			if mouse_check_button_pressed(mb_right) and edificio_bool[# mx, my]{
				mouse_clear(mb_right)
				edificio = edificio_id[# mx, my]
				if edificio.index != id_nucleo
					delete_edificio(edificio)
			}
		}
		//Cancelar construcción
		if mouse_check_button_pressed(mb_right){
			if build_index >= 0
				build_index = -1
			else if editor_herramienta > 0
				editor_herramienta = 0
		}
		draw_set_color(ui_boton_rojo)
		temp_complex = abtoxy(spawn_x, spawn_y)
		draw_circle_off(temp_complex[0], temp_complex[1], 200, true)
		draw_set_color(ui_fondo)
		draw_rectangle(0, 0, editor_panel_ancho, room_height, false)
		draw_set_color(ui_texto)
		size = terreno_max + ore_max + 3
		ypos = 10 - editor_panel_scroll * not DEVISE
		_visibles = DEVISE ? 5 * editor_panel_filas : size
		_paso = DEVISE ? 40 : 72
		sprite_boton_text = ""
		if size > _visibles
			deslizante[0] = 5 * floor(draw_deslizante_vertical(5, 10, 10 + editor_panel_filas * editor_panel_celda - 8, deslizante[0], 0, size - _visibles, 0) / 5)
		deslizante[0] = clamp(deslizante[0], 0, max(0, size - _visibles))
		len = min(deslizante[0] + _visibles, size)
		for(a = deslizante[0]; a < len; a++){
			b = 0
			if a < terreno_max and draw_sprite_boton(terreno_sprite[a],, 10 + (a mod 5) * editor_panel_celda, ypos, editor_panel_celda - 4, editor_panel_celda - 4,, hover_sprite_boton_text, {a : terreno_nombre[a]}){
				build_index = a
				editor_herramienta = 0
			}
			b += terreno_max
			if a >= b and a - b < ore_max and draw_sprite_boton(ore_sprite[a - b],, 10 + (a mod 5) * editor_panel_celda, ypos, editor_panel_celda - 4, editor_panel_celda - 4,, hover_sprite_boton_text, {a : recurso_nombre[ore_recurso[a - b]]}){
				build_index = a
				editor_herramienta = 0
			}
			b += ore_max
			if a = b++ and draw_sprite_boton(spr_equis,, 10 + (a mod 5) * editor_panel_celda, ypos, editor_panel_celda - 4, editor_panel_celda - 4,, hover_sprite_boton_text, {a : L.editor_borrar_menas}){
			    build_index = -1
			    editor_herramienta = 3
			}
			if a = b++ and draw_sprite_boton(dron_sprite[idd_arana],, 10 + (a mod 5) * editor_panel_celda, ypos, editor_panel_celda - 4, editor_panel_celda - 4,, hover_sprite_boton_text, {a : L.editor_cambiar_zona})
			    editor_herramienta = 1
			if a = b++ and draw_sprite_boton(edificio_sprite[id_nucleo],, 10 + (a mod 5) * editor_panel_celda, ypos, editor_panel_celda - 4, editor_panel_celda - 4,, hover_sprite_boton_text, {a : L.editor_cambiar_base})
				editor_herramienta = 2
			if (a mod 5) = 4
				ypos += editor_panel_celda
		}
		if deslizante[0] + _visibles < size and mouse_wheel_down() and mouse_x < editor_panel_ancho
			deslizante[0] += 5
		if deslizante[0] > 4 and mouse_wheel_up() and mouse_x < editor_panel_ancho
			deslizante[0] -= 5
		if sprite_boton_text != ""
			draw_text_background(mouse_x + 20, mouse_y, sprite_boton_text)
		ypos = DEVISE ? room_height - 400 : 70 - editor_panel_scroll + ceil(size / 5) * editor_panel_celda
		if array_length(misiones) > 0{
			xpos = 10
			if draw_boton(xpos, ypos - 40, L.editor_prev) and mision_actual > 0
				mision = misiones[--mision_actual]
			xpos = draw_text_xpos(xpos + 1.2 * text_x, ypos - 35, $"{mision_actual + 1}/{array_length(misiones)}")
			if draw_boton(xpos + 0.2 * text_x, ypos - 40, L.editor_next) and mision_actual < array_length(misiones) - 1
				mision = misiones[++mision_actual]
			draw_mision_texto(editor_panel_ancho)
		}
		if draw_boton(10, ypos, L.editor_objetivos, ui_azul){
			editor_menu = 1
			exit
		}
		ypos += text_y * 1.2
		if draw_boton(10, ypos, L.editor_editar_mapa, ui_azul){
			editor_prev_xsize = xsize
			editor_prev_ysize = ysize
			editor_menu = 2
			exit
		}
		ypos += text_y * 1.2
		if draw_boton(10, ypos, L.editar_desde_adentro, ui_azul){
			array_push(categoria_nombre_disponible, array_last(categoria_nombre))
			array_push(categoria_index_disponible, array_length(categoria_nombre) - 1)
			build_index = -1
			clear_edit()
			menu = MENU_EDITOR_JUEGO
			campos_iniciar()
			cheat = true
			camx = max(camx, 0)
		}
		ypos += text_y * 1.5
		build_size = round(draw_deslizante(50, 150, ypos, build_size, 1, 5, 2))
		ypos += 20
		xpos = 10
		xpos = draw_text_xpos(xpos, ypos, $"{L.editor_ignorar} ")
		a = scroll_list_begin(xpos, ypos, 0, array_concat(["..."], terreno_nombre),,, 0)
		ypos += text_y
		if a > 0{
			build_ignore[a - 1] = not build_ignore[a - 1]
		}
		for(a = 0; a < terreno_max; a++)
			if build_ignore[a]{
				if draw_boton(40, ypos, terreno_nombre[a],,,, false)
					build_ignore[a] = false
				ypos += text_y
			}
		ypos += 20
		xpos = 10
		xpos = draw_text_xpos(xpos, ypos, $"{L.editor_bioma} ")
		bioma = scroll_list_begin(xpos, ypos, bioma, bioma_list,,, 0)
		ypos += text_y
		_yb = DEVISE ? room_height - 140 : ypos + 20
		if BROWSER and draw_boton(10, _yb + _paso, L.editor_guardar, ui_azul) or (keyboard_check(vk_lcontrol) and keyboard_check_pressed(ord("S"))){
			get_file = 2
			input_layer = 1
			scan_files_save()
			keyboard_clear(ord("S"))
		}
		if BROWSER and draw_boton(10, _yb + 2 * _paso, L.editor_cargar, ui_azul) or (keyboard_check(vk_lcontrol) and keyboard_check_pressed(ord("A"))){
			get_file = 1
			input_layer = 1
			scan_files_save()
			keyboard_clear(ord("A"))
		}
		if get_file > 0{
			draw_set_color(ui_fondo)
			draw_rectangle(100, 100, room_width - 100, room_height - 100, false)
			draw_set_color(ui_texto)
			//Cargar
			if get_file = 1{
				a = draw_lista_archivos("Scenarios", ".txt", save_files, save_files_png)
				if a >= 0{
					input_layer = 0
					get_file = 0
					save_file = file_format(load_escenario_buffer("Scenarios/" + save_files[a]))
				}
			}
			//Guardar
			else if get_file = 2{
				draw_boton_text_counter = 0
				flag = false
				len = array_length(save_files)
				for(a = 0; a < len; a++)
					if draw_boton(140, 160 + 30 * a, save_files[a],,,,, 1){
						save_file = file_format(save_files[a])
						flag = true
					}
				if not flag{
					save_file = string(draw_boton_text(140, 160 + 30 * (array_length(save_files) + 1), save_file, false,,, 1))
					draw_text(140 + text_x, 160 + 30 * (array_length(save_files) + 1), ".txt")
					input_layer = 1
					if save_file != "" and (draw_boton(120, 160 + 30 * array_length(save_files), L.nuevo_archivo, ui_verde,,,, 1) or keyboard_check_pressed(vk_enter)){
						keyboard_clear(vk_enter)
						save_file = nombre_archivo(save_file, ".txt")
						flag = save_file != ""
					}
				}
				if flag{
					save_escenario_buffer($"Scenarios/{save_file}.txt")
					get_file = 0
					input_layer = 0
				}
			}
			if draw_boton_volver(120, 120, L.cancelar, 1){
				input_layer = 0
				get_file = 0
			}
		}
		if draw_boton_volver(10, _yb, L.salir){
			menu = MENU_PRINCIPAL
			camx = max(camx, 0)
			jugador = 2
			cheat = false
			build_index = -1
		}
		if not DEVISE{
			if toque_activo and toque_x < editor_panel_ancho{
				if toque_presionado
					panel_inicio_y = editor_panel_scroll
				if toque_movido
					editor_panel_scroll = panel_inicio_y + toque_y - mouse_y
			}
			editor_panel_scroll = clamp(editor_panel_scroll, 0, max(0, _yb + 3 * _paso + editor_panel_scroll - room_height))
		}
		if DEVISE or not toque_activo or toque_x > editor_panel_ancho
			control_camara(-editor_panel_ancho)
		scroll_list_end()
		update_cursor()
		if keyboard_check_pressed(ord("V"))
			clear_olas()
	}
}