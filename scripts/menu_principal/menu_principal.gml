function menu_principal(){
	with control{
		var ypos = 160, a = 0, xpos = 160, buffer = -1, prev_online_nombre = ""
		if image_index mod 3600 > 1800 and camx < xsize * 48 - room_width and camy < ysize * 14 - room_height{
			camx += 0.5
			camy += 0.5
		}
		else if camx > 0 and camy > 0{
			camx -= 0.5
			camy -= 0.5
		}
		dibujar_fondo()
		draw_set_alpha(0.5)
		draw_set_color(c_black)
		draw_rectangle(0, 0, room_width, room_height, false)
		draw_set_alpha(1)
		draw_set_halign(fa_left)
		draw_set_font(font_titulo)
		draw_set_color(c_white)
		draw_text_ypos(xpos, ypos, L.menu_hexdustry)
		draw_set_font(font_normal)
		xpos = 180
		if os_browser != browser_not_a_browser{
			ypos += text_y
			draw_text_ypos(xpos, ypos, L.menu_html)
			ypos += 2 * text_y
		}
		else
			ypos += 2 * text_y
		if hay_guardado{
			if draw_boton(xpos, ypos, L.continuar, ui_verde){
				buffer = buffer_load("last_save.save")
				if not load_game_buffer(buffer)
					show_message(L.archivo_obsoleto)
				buffer_delete(buffer)
			}
			ypos += text_y * 1.2
		}
		if draw_boton(xpos, ypos, L.menu_juego_rapido, hay_guardado ? ui_azul : ui_verde){
			input_layer = 1
			get_file = 2
			if array_length(misiones) = 0{
				tecnologia = false
				oleadas_tiempo_primera = 240
				oleadas_tiempo = 90
				multiplicador_vida_enemigos = 50
				cheat = false
				misiones = array_create(1, def_mision())
				mision = misiones[0]
				mision.objetivo = idm_sobrevivir_oleadas
				mision.target_num = 15
				flow = 0
				dificultad = 0
			}
			else{
				flow = 4
				dificultad = -1
			}
			if mapa >= 0 and load_escenario_buffer($"{DEFAULT_MAPS[mapa]}.txt", false) = ""
				mapa = -1
		}
		ypos += text_y * 1.2
		if draw_boton(xpos, ypos, L.menu_tutorial, ui_azul){
			menu = MENU_CAMPANNA
			campanna_panel = false
			campanna_seleccion = -1
			icosaedro_objetivo = campanna_defensa != -1 ? campanna_defensa : (campanna_en_curso != -1 ? campanna_en_curso : array_get_index(world_tutorial, min(world_nivel, array_length(tutorial_nombre))))
		}
		ypos += text_y * 1.2
		//Configuración online
		if BROWSER{
			if draw_boton(xpos, ypos, L.multijugador, ui_azul){
				input_layer = 1
				get_file = 4
				server_buscar_lan()
			}
		}
		else
			draw_boton(xpos, ypos, L.descargar_para_jugar_en_LAN, ui_gris)
		ypos += text_y * 2
		if draw_boton(xpos, ypos, L.menu_editor, ui_azul){
			build_index = -1
			mapa_editado = true
			menu = MENU_EDITOR
		}
		if enciclopedia > 0{
			draw_enciclopedia(false, 1)
			if enciclopedia = 0
				input_layer = 0
		}
		draw_set_halign(fa_left)
		if get_file > 0{
			if get_file != 5{
				draw_set_color(ui_fondo)
				draw_rectangle(100, 100, room_width - 100, room_height - 100, false)
				draw_set_color(ui_texto)
				draw_rectangle(100, 100, room_width - 100, room_height - 100, true)
				draw_set_halign(fa_center)
				draw_text(room_width / 2, 110, get_file = 1 ? L.menu_cargar_escenario : L.menu_juego_rapido)
			}
			draw_set_halign(fa_left)
			//Cargar Escenarios
			if get_file = 1{
				a = draw_lista_archivos("Scenarios", ".txt", save_files, save_files_png)
				if a >= 0{
					tecnologia = true
					mapa_editado = true
					GRABANDO = false
					if load_escenario_buffer("Scenarios/" + save_files[a]) != ""
						game_start()
				}
				if draw_boton_volver(120, 120, L.cancelar, 1){
					get_file = 2
				}
			}
			//Partida Nueva
			else if get_file = 2{
				ypos = 120
				if draw_boton_volver(120, ypos, L.cancelar, 1){
					get_file = 0
					input_layer = 0
					misiones = array_create(0, null_mision)
					modo_misiones = false
					game_mode = GAMEMODE_OLEADAS
					exit
				}
				ypos += text_y * 1.2
				draw_panel(110, ypos, room_width - 220, room_height - 200 - ypos, 0, 1, 1, panel_partida_nueva)
				ypos = room_height - 180
				draw_set_halign(fa_right)
				//Cargar partidas
				if BROWSER and draw_boton(room_width / 2 - 200, ypos, L.cargar_partida, ui_azul,,,, 1){
					if not nucleos[jugador].vivo
						game_terminar(fin_cerrar_juego, MENU_PRINCIPAL)
					get_file = 3
					scan_files_partidas()
				}
				draw_set_halign(fa_center)
				if BROWSER and draw_boton(room_width / 2, ypos, L.menu_grabaciones, ui_azul,,,, 1){
					if not nucleos[jugador].vivo
						game_terminar(fin_cerrar_juego, MENU_PRINCIPAL)
					get_file = 6
					grabaciones = scan_files("Grabaciones/*.rec", fa_none)
				}
				draw_set_halign(fa_left)
				if draw_boton(room_width / 2 + 200, ypos, L.menu_juego_rapido, ui_verde,,,, 1)
					game_start()
			}
			//Cargar partidas
			else if get_file = 3{
				a = draw_lista_archivos("Saves", ".save", partidas, partidas_png)
				if a >= 0{
					buffer = buffer_load("Saves/" + partidas[a])
					if not load_game_buffer(buffer)
						show_message(L.archivo_obsoleto)
					buffer_delete(buffer)
				}
				if draw_boton_volver(120, 120, L.cancelar, 1){
					get_file = 2
				}
			}
			//Multijugador
			else if get_file = 4{
				ypos = 110
				if draw_boton_volver(120, ypos, L.cancelar, 1){
					get_file = 0
					input_layer = 0
					exit
				}
				draw_set_halign(fa_center)
				draw_boton_text_counter = 0
				ypos += text_y * 1.2
				prev_online_nombre = online_nombre
				online_nombre = draw_boton_text(room_width / 2, ypos, online_nombre, false,, true, 1)
				if draw_sprite_boton(spr_random, 0, (room_width + text_x) / 2, ypos,,, 1){
					online_nombre = $"jugador_{irandom(255)}"
					ini_open("settings.ini")
					ini_key_delete("", "online_nombre")
					ini_close()
				}
				else if online_nombre != prev_online_nombre
					save_setting("", "online_nombre", online_nombre, false)
				ypos += text_y * 1.2
				if draw_boton(room_width / 2, ypos, $"{L.buscar_servidores_en_LAN}{server_buscando_lan ? " ..." : ""}", ui_azul,,,, 1)
					server_buscar_lan()
				ypos += text_y * 1.2
				if server_ip != "" and draw_boton(room_width / 2, ypos, $"{L.conectarse_a} {server_ip}", ui_verde,,,, 1){
					network_destroy(socket)
					socket = network_create_socket(network_socket_tcp)
					server = network_connect(socket, server_ip, 6500)
					if server >= 0
						server_hello()
				}
				ypos += text_y * 2
				server_ip = draw_boton_text(room_width / 2, ypos, server_ip, false,, true, 1)
				input_layer = 1
				get_file = 4
				if --server_buscando_lan_step <= 0
					server_buscando_lan = false
			}
			//Ajustes
			else if get_file = 5
				menu_pausa(false, 1)
			//Grabaciones
			else if get_file = 6{
				xpos = 120
				ypos = 200
				if array_length(grabaciones) = 0{
					draw_set_halign(fa_center)
					draw_text(room_width / 2, ypos, L.menu_sin_grabaciones)
					draw_set_halign(fa_left)
				}
				else for(a = 0; a < array_length(grabaciones); a++){
					if draw_boton(xpos, ypos, grabaciones[a],,,,, 1){
						buffer_delete(buffer_grabacion)
						buffer_grabacion = buffer_load($"Grabaciones/{grabaciones[a]}")
						if grabacion_read(){
							clear_edificios()
							game_start()
						}
					}
					if draw_sprite_boton(spr_basura,, xpos + text_x, ypos,,, 1){
						file_delete($"Grabaciones/{grabaciones[a]}")
						array_delete(grabaciones, a--, 1)
						continue
					}
					ypos += text_y * 1.2
				}
				if draw_boton_volver(120, 120, L.cancelar, 1){
					get_file = 2
				}
			}
		}
		else if BROWSER and not DEVISE and keyboard_check_pressed(vk_backspace){
			game_terminar(fin_cerrar_juego, MENU_PRINCIPAL)
			game_end()
		}
		draw_set_valign(fa_bottom)
		draw_text(10, room_height - 10, "Tomás Ramdohr")
		draw_set_valign(fa_top)
		if draw_sprite_boton(spr_ajustes, 0, room_width - 64, 0, 64, 64){
			input_layer = 1
			get_file = 5
		}	
		if draw_sprite_boton(spr_manual, 0, room_width - 64, 64, 64, 64){
			input_layer = 1
			enciclopedia = 1
		}
		update_cursor()
		if BROWSER and keyboard_check_pressed(vk_escape)
			game_end()
		for(a = 0; a < IDIOMAS; a++)
			if draw_sprite_boton(spr_bandera, a, 20 + 80 * a, 20, 64, 48,, function(data){draw_text_background(0, 80, IDIOMA_NAME[data.a])}, {a : a}){
				idioma = a
				save_setting("", "Idioma", idioma, true)
				set_idioma()
			}
	}
}