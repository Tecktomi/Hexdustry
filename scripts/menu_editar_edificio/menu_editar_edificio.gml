function menu_editar_edificio(){
	with control{
		var index = 0, a = 0, xpos = 0, ypos = 0, b = 0, size = 0, buffer = -1, aa = 0, bb = 0, c = 0, len = 0, width = 0, val = 0, len_2 = 0, len_3 = 0
		var height = 0, _resto = 0, flag = false, temp_text = "", text1 = "", text2 = "", temp_complex = array_create(0, 0), temp_array_real = array_create(0, 0)
		var edificio = null_edificio, temp_edificio = null_edificio, _procesador = {instruccion : array_create(0, array_create(1, 0))}
		draw_set_valign(fa_top)
		edificio = show_menu_build
		index = edificio.index
		if index = id_procesador{
			draw_boton_text_counter = 0
			draw_set_color(ui_color_procesador)
			draw_roundrect(100, 100, room_width - 100, room_height - 100, false)
			draw_set_color(ui_texto)
			draw_roundrect(100, 100, room_width - 100, room_height - 100, true)
			draw_set_halign(fa_center)
			if draw_boton(room_width / 2, 110, L.procesador_vincular,,,, false){
				procesador_select = edificio
				show_menu = false
			}
			draw_set_halign(fa_left)
			ypos = 150
			size = array_length(edificio.instruccion)
			//SCROLL
			scroll(110, ypos, size, lista_filas, editor_item_size, scroll_procesador, {xpos : 150, ypos : ypos, edificio : edificio, size : size, b : 0})
			if procesador_link_handle != -1 and mouse_check_button_released(mb_left)
				procesador_link_handle = -1
			scroll_list_end()
			xpos = 150
			ypos += min(size, lista_filas) * editor_item_size
			if draw_boton(xpos, ypos, L.procesador_add, ui_azul,,, false) or keyboard_check_pressed(vk_enter){
				keyboard_clear(vk_enter)
				procesador_add = true
				input_layer = 1
			}
			if not procesador_add and get_file = 0 and input_layer = 0 and procesador_link_handle = -1 and toque_fuera(100, 100, room_width - 100, room_height - 100){
				mouse_clear(mb_left)
				show_menu = false
			}
			if procesador_add{
				len = array_length(PROCESADOR_INSTRUCCIONES_LENGTH)
				for(a = 0; a < len; a++)
					width = max(width, string_width($"{procesador_instrucciones_nombre[a]} ({a})"))
				draw_set_color(ui_borde)
				draw_rectangle((room_width - width) / 2 - 4, 200 - 4, (room_width + width) / 2 + 4, 200 + 20 * array_length(PROCESADOR_INSTRUCCIONES_LENGTH) + 4, false)
				draw_set_color(ui_texto)
				draw_rectangle((room_width - width) / 2 - 4, 200 - 4, (room_width + width) / 2 + 4, 200 + 20 * array_length(PROCESADOR_INSTRUCCIONES_LENGTH) + 4, true)
				draw_set_halign(fa_center)
				len = array_length(PROCESADOR_INSTRUCCIONES_LENGTH)
				for(a = 0; a < len; a++)
					if draw_boton(room_width / 2, 200 + 20 * a, $"{procesador_instrucciones_nombre[a]} ({a})",,,, false, 1) or keyboard_check_pressed(ord(string(a))){
						set_edificio_instruccion(edificio, cambio_instrucciones_add_comando, {instruccion : a}, true)
						procesador_add = false
						input_layer = 0
						break
					}
				draw_set_halign(fa_left)
				if mouse_check_button_pressed(mb_right) or keyboard_check_pressed(vk_enter) or toque_fuera((room_width - width) / 2 - 4, 200 - 4, (room_width + width) / 2 + 4, 200 + 20 * array_length(PROCESADOR_INSTRUCCIONES_LENGTH) + 4){
					keyboard_clear(vk_enter)
					mouse_clear(mb_right)
					mouse_clear(mb_left)
					procesador_add = false
					input_layer = 0
				}
			}
			ypos = 150
			len = array_length(edificio.variables)
			for(a = 0; a < len; a++){
				draw_set_halign(fa_right)
				draw_text(room_width - 120, ypos, $"VAR_{a}: ")
				draw_set_halign(fa_left)
				val = draw_boton_text(room_width - 120, ypos, edificio.variables[a],, true)
				if edificio.variables[a] != val
					set_edificio_instruccion(edificio, cambio_instrucciones_set_variable, {instruccion : a, valor : val}, true)
				ypos += 20
			}
			draw_set_halign(fa_right)
			if draw_boton(room_width - 120, 500, L.procesador_next_step, ui_azul,,, false) or keyboard_check_pressed(vk_space){
				keyboard_clear(vk_space)
				set_edificio_instruccion(edificio, cambio_instruccion_next, {instruccion : 0}, true)
			}
			if BROWSER and draw_boton(room_width - 120, 530, L.procesador_guardar, ui_azul,,, false) or (keyboard_check(vk_control) and keyboard_check_pressed(ord("S"))){
				save_codes = scan_files("Codes/*.txt", fa_none)
				get_file = 1
				input_layer = 1
				keyboard_clear(ord("S"))
			}
			if BROWSER and draw_boton(room_width - 120, 560, L.procesador_cargar, ui_azul,,, false) or (keyboard_check(vk_control) and keyboard_check_pressed(ord("A"))){
				save_codes = scan_files("Codes/*.txt", fa_none)
				get_file = 2
				input_layer = 1
				keyboard_clear(ord("A"))
			}
			draw_set_halign(fa_left)
			if get_file > 0{
				draw_set_color(ui_fondo)
				draw_rectangle(100, 100, room_width - 100, room_height - 100, false)
				draw_set_color(ui_texto)
				//Cargar
				if get_file = 2{
					len = array_length(save_codes)
					for(a = 0; a < len; a++)
						if draw_boton(140, 160 + 30 * a, save_codes[a],,,,, 1){
							input_layer = 0
							get_file = 0
							buffer = buffer_load("Codes/" + save_codes[a])
							_procesador = {instruccion : array_create(0, array_create(1, 0))}
							load_procesador(buffer, _procesador)
							buffer_delete(buffer)
							for(b = array_length(edificio.instruccion) - 1; b >= 0; b--)
								set_edificio_instruccion(edificio, cambio_instrucciones_delete_comando, {instruccion : b}, true)
							len_2 = array_length(_procesador.instruccion)
							for(b = 0; b < len_2; b++){
								set_edificio_instruccion(edificio, cambio_instrucciones_add_comando, {instruccion : _procesador.instruccion[b, 0]}, true)
								len_3 = array_length(_procesador.instruccion[b])
								for(c = 1; c < len_3; c++)
									set_edificio_instruccion(edificio, cambio_instruccion_set, {instruccion : b, pos : c, valor : _procesador.instruccion[b, c]}, true)
							}
						}
				}
				//Guardar
				else if get_file = 1{
					flag = false
					len = array_length(save_codes)
					for(a = 0; a < len; a++)
						if draw_boton(140, 160 + 30 * a, save_codes[a],,,,, 1){
							codigo_file = file_format(save_codes[a])
							flag = true
						}
					codigo_file = string(draw_boton_text(140, 160 + 30 * (array_length(save_codes) + 1), codigo_file, false,,, 1))
					draw_text(140 + text_x, 160 + 30 * (array_length(save_codes) + 1), ".txt")
					input_layer = 1
					if codigo_file != "" and (draw_boton(120, 160 + 30 * array_length(save_codes), L.nuevo_archivo,,,,, 1) or keyboard_check_pressed(vk_enter)){
						keyboard_clear(vk_enter)
						codigo_file = nombre_archivo(codigo_file, ".txt")
						flag = codigo_file != ""
					}
					if flag{
						buffer = buffer_create(6, buffer_grow, 1)
						save_procesador(buffer, edificio)
						buffer_save(buffer, $"Codes/{codigo_file}.txt")
						buffer_delete(buffer)
						input_layer = 0
						get_file = 0
					}
				}
				if draw_boton_volver(120, 120, L.cancelar, 1){
					input_layer = 0
					get_file = 0
				}
			}
		}
		else if index = id_memoria{
			draw_boton_text_counter = 0
			draw_set_color(ui_color_procesador)
			draw_rectangle((room_width - 840) / 2, 100, (room_width + 840) / 2, 480, false)
			draw_set_color(ui_texto)
			draw_rectangle((room_width - 840) / 2, 100, (room_width + 840) / 2, 480, true)
			draw_set_halign(fa_center)
			draw_text(room_width / 2, 110, edificio_nombre[edificio.index])
			draw_set_halign(fa_left)
			for(a = 0; a < 128; a++){
				xpos = (a mod 8) * 100 + (room_width - 800) / 2
				ypos = (a div 8) * 20 + 140
				if is_real(edificio.variables[a]){
					draw_set_color(make_color_rgb(127, 127, 255))
					draw_set_halign(fa_right)
				}
				else{
					draw_set_color(make_color_rgb(255, 91, 91))
					draw_set_halign(fa_left)
				}
				draw_rectangle(xpos, ypos, xpos + 100, ypos + 20, false)
				draw_set_color(ui_texto)
				draw_rectangle(xpos, ypos, xpos + 100, ypos + 20, true)
				b = draw_boton_text(xpos + 100 * (is_real(edificio.variables[a])), ypos, edificio.variables[a],, true,,, 100)
				if edificio.variables[a] != b
					if is_real(b)
						set_edificio_instruccion(edificio,, {instruccion : a, valor : real(b)}, true)
					else
						set_edificio_instruccion(edificio,, {instruccion : a, valor : string(b)}, true)
			}
			draw_set_halign(fa_left)
			if input_layer = 0 and toque_fuera((room_width - 840) / 2, 100, (room_width + 840) / 2, 480){
				mouse_clear(mb_left)
				show_menu = false
			}
		}
		else{
			temp_complex = abtoxy(edificio.a, edificio.b)
			width = 80 * zoom
			height = 80 * zoom
			aa = clamp(temp_complex[0] * zoom - camx, width, room_width - width)
			bb = clamp(temp_complex[1] * zoom - camy, 0, room_height - height)
			draw_set_color(ui_borde)
			draw_triangle(aa - 10 * zoom, bb + 20 * zoom, aa + 10 * zoom, bb + 20 * zoom, aa, bb + 10 * zoom, false)
			draw_rectangle(aa - 80 * zoom, bb + 20 * zoom, aa + 80 * zoom, bb + 40 * zoom, false)
			if tag_edificio_elige_recurso[index]
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + TILE_WIDTH * ceil(rss_max / 5)) * zoom, false)
			else if index = id_liquido_infinito
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + 20 * liquido_max) * zoom, false)
			else if index = id_planta_quimica
				draw_rectangle(aa - 90 * zoom, bb + 40 * zoom, aa + 90 * zoom, bb + (40 + 20 * array_length(planta_quimica_receta)) * zoom, false)
			else if tag_edificio_fabrica_drones[index]{
				temp_array_real = (index = id_fabrica_de_drones) ? fabrica_de_drones_array : fabrica_de_drones_grande_array
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + 20 * array_length(temp_array_real)) * zoom, false)
			}
			else if index = id_refineria_de_petroleo{
				c = max(max(string_width(recurso_nombre[idr_compuesto_incendiario]), string_width(recurso_nombre[idr_plastico]), string_width(recurso_nombre[idr_azufre])) + string_width(": 100%"), 200)
				draw_rectangle(aa - c * zoom / 2, bb + 40 * zoom, aa + c * zoom / 2, bb + 120 * zoom, false)
			}
			else if index = id_silo_de_misiles
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + 20 * (array_length(misiles_nombre) - not permitir_nuclear)) * zoom, false)
			else if index = id_antena
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + 60 * zoom, false)
			else if index = id_puerto_de_carga{
				width = max(width, string_width(L.procesador_add) * zoom / 2)
				for(a = array_length(edificio.instruccion) - 1; a >= 0; a--){
					text1 = edificio_bool[# edificio.instruccion[a, 1], edificio.instruccion[a, 2]] ? edificio_nombre[edificio_id[# edificio.instruccion[a, 1], edificio.instruccion[a, 2]].index] : "..."
					text2 = edificio_bool[# edificio.instruccion[a, 3], edificio.instruccion[a, 4]] ? edificio_nombre[edificio_id[# edificio.instruccion[a, 3], edificio.instruccion[a, 4]].index] : "..."
					width = max(width, (string_width($"{L.puerto_carga_llevar} {recurso_nombre[edificio.instruccion[a, 0]]} {L.puerto_carga_de} {text1} {L.puerto_carga_a} {text2}") + 20) * zoom / 2)
				}
				draw_rectangle(aa - width, bb + 40 * zoom, aa + width, bb + 20 * min(3 + array_length(edificio.instruccion), max(2 + PUERTO_CARGA_INSTRUCCIONES, 2 + array_length(edificio.instruccion))) * zoom, false)
			}
			draw_set_color(ui_fondo)
			draw_triangle(aa - 10 * zoom, bb + 20 * zoom, aa + 10 * zoom, bb + 20 * zoom, aa, bb + 10 * zoom, true)
			draw_rectangle(aa - 80 * zoom, bb + 20 * zoom, aa + 80 * zoom, bb + 40 * zoom, true)
			draw_set_color(ui_texto)
			if tag_edificio_invertible[index]
				draw_text(aa - 80 * zoom, bb + 20 * zoom, L.show_menu_invertir)
			if tag_edificio_elige_recurso[index]{
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + TILE_WIDTH * ceil(rss_max / 5)) * zoom, true)
				for(a = 0; a < rss_max; a++)
					draw_sprite_stretched(recurso_sprite[a], 0, aa + (-80 + 32 * (a mod 5)) * zoom, bb + (40 + TILE_WIDTH * floor(a / 5)) * zoom, 32 * zoom, TILE_WIDTH * zoom)
			}
			if index = id_liquido_infinito{
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + 20 * liquido_max) * zoom, true)
				draw_text(aa - 80 * zoom, bb + 20 * zoom, L.show_menu_ningun_liquido)
				for(a = 0; a < liquido_max; a++)
					draw_text(aa - 80 * zoom, bb + (40 + 20 * a) * zoom, liquido_nombre[a])
			}
			if index = id_planta_quimica{
				draw_rectangle(aa - 90 * zoom, bb + 40 * zoom, aa + 90 * zoom, bb + (40 + 20 * array_length(planta_quimica_receta)) * zoom, true)
				draw_text(aa - 80 * zoom, bb + 20 * zoom, L.show_menu_receta)
				len = array_length(planta_quimica_receta)
				for(a = 0; a < len; a++){
					draw_sprite(planta_quimica_sprite[a], 0, aa - 80 * zoom, bb + (50 + 20 * a) * zoom)
					draw_text(aa - 70 * zoom, bb + (40 + 20 * a) * zoom, planta_quimica_receta[a])
				}
			}
			if tag_edificio_fabrica_drones[index]{
				temp_array_real = (index = id_fabrica_de_drones) ? fabrica_de_drones_array : fabrica_de_drones_grande_array
				len = array_length(temp_array_real)
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + 20 * len) * zoom, true)
				draw_text(aa - 80 * zoom, bb + 20 * zoom, L.show_menu_unidad)
				for(a = 0; a < len; a++)
					draw_text(aa - 80 * zoom, bb + (40 + 20 * a) * zoom, dron_nombre[temp_array_real[a]])
				if edificio.select < 0 or tag_dron_seleccionable[edificio.select]{
					if edificio.array_real[0] != -1
						draw_sprite_off(spr_target, 0, edificio.array_real[0], edificio.array_real[1])
					if mouse_check_button_pressed(mb_right){
						mouse_clear(mb_right)
						set_edificio_instruccion(edificio, cambio_target_drones, {desa : (mouse_x + camx) / zoom, desb : (mouse_y + camy) / zoom}, true)
					}
				}
			}
			else if index = id_deposito
				draw_text(aa - 80 * zoom, bb + 20 * zoom, L.vaciar)
			else if index = id_refineria_de_petroleo{
				val = round(draw_deslizante(aa - 100 * zoom, aa + 100 * zoom, bb + 50 * zoom, edificio.select, 0, 100, 0))
				_resto = round(100 * abs(edificio.select - REFINERIA_PLASTICO) / REFINERIA_PLASTICO)
				draw_set_halign(fa_center)
				if draw_boton(aa, bb + 60 * zoom, $"{recurso_nombre[idr_compuesto_incendiario]}: {edificio.select > REFINERIA_PLASTICO ? _resto : 0}%",,,, false)
					val = 100
				if draw_boton(aa, bb + 80 * zoom, $"{recurso_nombre[idr_plastico]}: {100 - _resto}%",,,, false)
					val = REFINERIA_PLASTICO
				if draw_boton(aa, bb + 100 * zoom, $"{recurso_nombre[idr_azufre]}: {edificio.select < REFINERIA_PLASTICO ? _resto : 0}%",,,, false)
					val = 0
				if val != edificio.select
					set_edificio(edificio.mode, val, edificio, true)
				draw_set_halign(fa_left)
			}
			else if index = id_silo_de_misiles{
				draw_rectangle(aa - 80 * zoom, bb + 40 * zoom, aa + 80 * zoom, bb + (40 + 20 * (array_length(misiles_nombre) - not permitir_nuclear)) * zoom, true)
				draw_text(aa - 80 * zoom, bb + 20 * zoom, L.show_menu_receta)
				for(a = 0; a < misiles_max; a++)
					if permitir_nuclear or a != 2
						draw_text(aa - 70 * zoom, bb + (40 + 20 * a) * zoom, misiles_nombre[a])
			}
			else if index = id_antena{
				draw_set_halign(fa_center)
				draw_text(aa, bb + 20 * zoom, $"{88 + 0.3 * edificio.select}[MHz]")
				draw_set_halign(fa_left)
				val = round(draw_deslizante(aa - 70 * zoom, aa + 70 * zoom, bb + 50 * zoom, edificio.select, 0, frecuencia_max - 1, 0))
				if val != edificio.select
					set_edificio(edificio.mode, val, edificio, true)
			}
			else if index = id_puerto_de_carga{
				draw_boton_text_counter = 0
				ypos = bb + 40 * zoom
				len = array_length(edificio.instruccion)
				for(a = 0; a < len; a++){
					xpos = aa - width
					xpos = draw_text_xpos(xpos, ypos, $"{L.puerto_carga_llevar} ")
					b = scroll_list_begin(xpos, ypos, edificio.instruccion[a, 0], recurso_nombre,, 10)
					if edificio.instruccion[a, 0] != b
						set_edificio_instruccion(edificio, cambio_instrucciones_cambio_recurso, {rss : b, instruccion : a}, true)
					xpos += text_x
					xpos = draw_text_xpos(xpos, ypos, $" {L.puerto_carga_de} ")
					temp_text = edificio_bool[# edificio.instruccion[a, 1], edificio.instruccion[a, 2]] ? edificio_nombre[edificio_id[# edificio.instruccion[a, 1], edificio.instruccion[a, 2]].index] : "..."
					if draw_boton(xpos, ypos, temp_text,,,, false){
						puerto_carga_link = edificio
						puerto_carga_rss = edificio.instruccion[a, 0]
						puerto_carga_select = 1
						puerto_carga_instruccion = a
					}
					xpos += text_x
					xpos = draw_text_xpos(xpos, ypos, $" {L.puerto_carga_a} ")
					temp_text = edificio_bool[# edificio.instruccion[a, 3], edificio.instruccion[a, 4]] ? edificio_nombre[edificio_id[# edificio.instruccion[a, 3], edificio.instruccion[a, 4]].index] : "..."
					if draw_boton(xpos, ypos, temp_text,,,, false){
						puerto_carga_link = edificio
						puerto_carga_rss = edificio.instruccion[a, 0]
						puerto_carga_select = 2
						puerto_carga_instruccion = a
					}
					xpos += text_x
					if draw_sprite_boton(spr_basura, 0, xpos, ypos){
						set_edificio_instruccion(edificio, cambio_instrucciones_delete_comando, {instruccion : a}, true)
						break
					}	
					ypos += 20 * zoom
				}
				if len < PUERTO_CARGA_INSTRUCCIONES and draw_boton(aa - width, ypos, L.procesador_add,,,, false)
					set_edificio_instruccion(edificio, cambio_instrucciones_add_comando,, true)
				scroll_list_end()
			}
			if mouse_x > aa - 80 * zoom and mouse_y > bb + 20 * zoom and mouse_x < aa + 80 * zoom{
				if tag_edificio_invertible[index]{
					if mouse_check_button_pressed(mb_left) and mouse_y < bb + 40 * zoom{
						mouse_clear(mb_left)
						show_menu = false
						set_edificio(not edificio.mode, edificio.select, edificio, true)
					}
				}
				if tag_edificio_elige_recurso[index]{
					if mouse_y < bb + (40 + TILE_WIDTH * ceil(rss_max / 5)) * zoom{
						a = floor((mouse_x - (aa - 80 * zoom)) / (32 * zoom)) + 5 * floor((mouse_y - (bb + 40 * zoom)) / (TILE_WIDTH * zoom))
						if a >= 0 and a < rss_max{
							draw_text_background(mouse_x + 20, mouse_y, texto_recurso(a))
							cursor = cr_handpoint
							if mouse_check_button_pressed(mb_left){
								mouse_clear(mb_left)
								show_menu = false
								if a != edificio.select
									set_edificio(edificio.mode, a, edificio, true)
							}
						}
					}
				}
				else if index = id_liquido_infinito{
					if mouse_check_button_pressed(mb_left) and mouse_y < bb + (40 + 20 * liquido_max) * zoom{
						mouse_clear(mb_left)
						show_menu = false
						a = floor((mouse_y - (bb + 40 * zoom)) / (20 * zoom))
						if a != edificio.select
							set_edificio(edificio.mode, a, edificio, true)
					}
				}
				else if index = id_planta_quimica{
					if mouse_y > bb + 40 * zoom and mouse_y < bb + (40 + 20 * array_length(planta_quimica_receta)) * zoom{
						a = clamp(floor((mouse_y - (bb + 40 * zoom)) / (20 * zoom)), 0, array_length(planta_quimica_receta) - 1)
						draw_text_background(mouse_x + 20, mouse_y, planta_quimica_descripcion[a])
						cursor = cr_handpoint
						if mouse_check_button_pressed(mb_left){
							mouse_clear(mb_left)
							show_menu = false
							if a != edificio.select
								set_edificio(edificio.mode, a, edificio, true)
						}
					}
				}
				else if tag_edificio_fabrica_drones[index]{
					temp_array_real = (index = id_fabrica_de_drones) ? fabrica_de_drones_array : fabrica_de_drones_grande_array
					len = array_length(temp_array_real)
					if mouse_y > bb + 40 * zoom and mouse_y < bb + (40 + 20 * len) * zoom{
						a = temp_array_real[floor((mouse_y - (bb + 40 * zoom)) / (20 * zoom))]
						temp_text = $"{dron_descripcion[a]}\n"
						for(b = array_length(dron_precio_id[a]) - 1; b >= 0; b--)
							temp_text += $"  {texto_costo(dron_precio_id[a, b], dron_precio_num[a, b])}\n"
						draw_text_background(mouse_x + 20, mouse_y, temp_text)
						cursor = cr_handpoint
						if mouse_check_button_pressed(mb_left){
							mouse_clear(mb_left)
							show_menu = false
							if a != edificio.select
								set_edificio(edificio.mode, a, edificio, true)
						}
					}
				}
				else if index = id_deposito{
					if edificio.flujo.liquido >= 0{
						if edificio.flujo.liquido_forzado = 0{
							if mouse_check_button_pressed(mb_left){
								mouse_clear(mb_left)
								show_menu = false
								set_edificio_instruccion(edificio, cambio_vaciar_deposito,, true)
							}
						}
						else{
							draw_set_halign(fa_center)
							draw_text_background(aa + 80 * zoom, bb + 80 * zoom, $"{L.no_se_puede_vaciar} {texto_liquido(edificio.flujo.liquido)}")
							draw_set_halign(fa_left)
							for(a = array_length(edificio.flujo.edificios) - 1; a >= 0; a--){
								temp_edificio = edificio.flujo.edificios[a]
								if not tag_edificio_tuberia[temp_edificio.index]
									draw_edificio_borde(temp_edificio, ui_boton_rojo, abs(sin(image_index / 20)))
							}
						}
					}
				}
				else if index = id_silo_de_misiles{
					if mouse_y > bb + 40 * zoom and mouse_y < bb + (40 + 20 * (array_length(misiles_nombre) - not permitir_nuclear)) * zoom{
						a = clamp(floor((mouse_y - (bb + 40 * zoom)) / (20 * zoom)), 0, array_length(misiles_nombre) - 1)
						draw_text_background(mouse_x + 20, mouse_y, misiles_descripcion[a])
						cursor = cr_handpoint
						if mouse_check_button_pressed(mb_left){
							mouse_clear(mb_left)
							show_menu = false
							if a != edificio.select
								set_edificio(edificio.mode, a, edificio, true)
						}
					}
				}
			}
			else if mouse_check_button_pressed(mb_left) or toque_tap()
				show_menu = false
		}
		if mouse_check_button_pressed(mb_right) or keyboard_check_pressed(vk_escape){
			procesador_link_handle = -1
			keyboard_clear(vk_escape)
			mouse_clear(mb_right)
			show_menu = false
			input_layer = 0
		}
	}
}