function menu_campanna(){
	with control{
		var a = 0, b = 0, xpos = 110, ypos = 0, _entrar = -1, _radio = 0, _paso = 0, _mision = 0, len = 0, _cerrar = false, _destacado = false, _texto = ""
		var _produccion = array_create(0, 0)
		dibujar_fondo()
		draw_set_alpha(0.5)
		draw_set_color(c_black)
		draw_rectangle(0, 0, room_width, room_height, false)
		draw_set_alpha(1)
		draw_set_color(c_ltgray)
		draw_roundrect(100, 100, room_width - 100, room_height - 100, false)
		draw_set_halign(fa_left)
		draw_set_valign(fa_top)
		if string_ends_with(keyboard_string, "cheat"){
			keyboard_string = ""
			campanna_debug = not campanna_debug
		}
		_produccion = campanna_produccion()
		_radio = room_height / 2 - 140
		_paso = campanna_tutorial_paso()
		_mision = array_get_index(world_tutorial, 2)
		if _paso = TUTORIAL_CAMPANNA_ATACAR and campanna_tutorial_previo != TUTORIAL_CAMPANNA_ATACAR
			icosaedro_objetivo = _mision
		campanna_tutorial_previo = _paso
		if draw_boton_volver(110, 110, L.volver)
			menu = MENU_PRINCIPAL
		xpos += text_x + 20
		if draw_boton(xpos, 110, L.enciclopedia_tecnologia, campanna_panel ? ui_verde : ui_azul){
			campanna_panel = not campanna_panel
			deslizante[0] = 0
			deslizante[1] = 0
		}
		if _paso = TUTORIAL_CAMPANNA_ABRIR or _paso = TUTORIAL_CAMPANNA_CERRAR
			draw_resaltar(xpos, 110, xpos + text_x, 110 + text_y)
		xpos += text_x + 20
		if campanna_mensaje = CAMPANNA_MENSAJE_NINGUNO{
			if campanna_defensa != -1{
				if draw_boton(xpos, 110, L.campanna_defender, ui_verde)
					_entrar = campanna_defensa
				xpos += text_x + 20
				if draw_boton(xpos, 110, L.campanna_ceder, ui_rojo)
					perder_territorio(campanna_defensa)
			}
			else if campanna_en_curso = -1{
				if draw_boton(xpos, 110, L.campanna_pasar_turno, ui_azul)
					pasar_turno()
				if _paso = TUTORIAL_CAMPANNA_TURNO
					draw_resaltar(xpos, 110, xpos + text_x, 110 + text_y)
			}
			else{
				if draw_boton(xpos, 110, L.continuar, ui_verde)
					_entrar = campanna_en_curso
				xpos += text_x + 20
				if draw_boton(xpos, 110, L.campanna_abandonar, ui_rojo)
					terminar_ataque()
			}
		}
		draw_set_color(c_black)
		ypos = 110 + text_y + 20
		draw_text(110, ypos, $"{L.campanna_turno}: {campanna_turno}")
		ypos += string_height("A") + 10
		for(a = 0; a < rss_max; a++)
			if campanna_recursos[a] > 0 or _produccion[a] > 0{
				draw_sprite_stretched(recurso_sprite[a], 0, 110, ypos, 32, 32)
				draw_text(150, ypos + 16 - string_height("A") / 2, _produccion[a] > 0 ? $"{campanna_recursos[a]} (+{_produccion[a]})" : string(campanna_recursos[a]))
				ypos += 36
			}
		if campanna_panel{
			sprite_boton_text = ""
			ypos = 110 + text_y + 20
			xpos = room_width / 2 - _radio
			draw_panel(xpos, ypos, room_width - 110 - xpos, room_height - 110 - ypos, 0, 1, 0, panel_campanna_tecnologia, {cx : (xpos + room_width - 110) / 2, y1 : ypos, y2 : room_height - 110, marca : _paso = TUTORIAL_CAMPANNA_HORNO ? id_horno : (_paso = TUTORIAL_CAMPANNA_RIFLE ? id_rifle : -1)})
		}
		else{
			for(a = array_length(world_visible) - 1; a >= 0; a--){
				if world_visible[a] = 0 and not campanna_debug
					icosaedro_color[a] = world_color_oculto
				else if world_enemigo[a]
					icosaedro_color[a] = (a = campanna_en_curso or campanna_atacable(a)) ? merge_color(world_color_enemigo, world_color_disponible, 0.5) : (a = CAMPANNA_CAPITAL_ENEMIGA ? world_color_capital_enemiga : world_color_enemigo)
				else if world_visible[a] = 2
					icosaedro_color[a] = a = campanna_defensa ? merge_color(world_color_capturado, world_color_enemigo, abs(sin(image_index / 20))) : world_color_capturado
				else
					icosaedro_color[a] = (a = campanna_en_curso or campanna_atacable(a)) ? world_color_disponible : world_color_bloqueado
				icosaedro_textura[a] = (world_visible[a] = 0 and not campanna_debug) ? -1 : world_bioma[a]
			}
			if _paso = TUTORIAL_CAMPANNA_ATACAR
				icosaedro_color[_mision] = merge_color(world_color_disponible, c_white, abs(sin(image_index / 20)))
			if campanna_seleccion != -1 and world_visible[campanna_seleccion] != 2
				campanna_seleccion = -1
			if campanna_seleccion != -1
				icosaedro_color[campanna_seleccion] = merge_color(icosaedro_color[campanna_seleccion], c_white, 0.4)
			a = draw_icosaedro(room_width / 2, room_height / 2, _radio, campanna_mensaje = CAMPANNA_MENSAJE_NINGUNO ? 0 : -1)
			if a != -1{
				if world_visible[a] = 2
					campanna_seleccion = a
				else{
					campanna_seleccion = -1
					if campanna_defensa = -1 and (a = campanna_en_curso or campanna_atacable(a))
						_entrar = a
				}
			}
			if campanna_debug{
				draw_set_halign(fa_center)
				draw_set_valign(fa_middle)
				for(a = array_length(world_visible) - 1; a >= 0; a--)
					if icosaedro_z[a] > 0
						draw_text_background(icosaedro_cx[a], icosaedro_cy[a], string(a) + (world_tutorial[a] > 0 ? "*" : ""))
				draw_set_halign(fa_left)
				draw_set_valign(fa_top)
			}
			a = icosaedro_hover = -1 ? campanna_seleccion : icosaedro_hover
			if a != -1 and (world_visible[a] > 0 or campanna_debug){
				xpos = room_width / 2 + _radio + 20
				draw_sprite_ext(world_bioma_sprite[world_bioma[a]], 0, (xpos + room_width - 110) / 2, 200, 4, 4, 0, c_white, 1)
				b = (world_nivel_territorio[a] - 1) div 2
				_texto = world_tutorial[a] > 0 ? $"{L.menu_mision} {world_tutorial[a]}" : $"{L.dificultad}: {b = 0 ? L.facil : (b = 1 ? L.medio : L.dificil)}"
				if world_enemigo[a]
					_texto += "\n" + (a = CAMPANNA_CAPITAL_ENEMIGA ? L.campanna_capital_enemiga : L.campanna_territorio_enemigo)
				if a = campanna_defensa
					_texto += $"\n{L.campanna_bajo_ataque}"
				if a = campanna_en_curso
					_texto += $"\n{L.campanna_en_curso}"
				_texto += $"\n\n{L.campanna_produccion}:" + campanna_texto_recursos(world_produccion_id[a], campanna_produccion_territorio(a), "+")
				if world_visible[a] = 2
					_texto += $"\n{L.campanna_mejora}: {world_mejora[a]}/{CAMPANNA_MEJORA_MAX}"
				if world_visible[a] = 1{
					if a != campanna_en_curso{
						if array_length(world_costo_num[a]) > 0
							_texto += $"\n\n{L.campanna_costo}:" + campanna_texto_recursos(world_costo_id[a], world_costo_num[a],, true, campanna_costo_multiplicador(a))
						if array_length(world_requisitos[a]) > 0{
							_texto += $"\n\n{L.campanna_requisitos}:"
							len = array_length(world_requisitos[a])
							for(b = 0; b < len; b++)
								_texto += $"\n  {texto_sprite(edificio_sprite[world_requisitos[a, b]])} {campanna_tecnologia[world_requisitos[a, b]] ? edificio_nombre[world_requisitos[a, b]] : texto_colorear(edificio_nombre[world_requisitos[a, b]], "red")}"
						}
					}
					if array_length(world_botin_num[a]) > 0 and world_tutorial[a] >= world_nivel
						_texto += $"\n\n{L.campanna_botin}:" + campanna_texto_recursos(world_botin_id[a], world_botin_num[a])
				}
				draw_set_color(c_black)
				ypos = draw_texto(xpos, 270, room_width - 120 - xpos, _texto) + 15
				if a = campanna_seleccion{
					_destacado = a = campanna_defensa or (campanna_defensa = -1 and campanna_en_curso = -1 and campanna_mensaje = CAMPANNA_MENSAJE_NINGUNO)
					if draw_boton(xpos, ypos, a = campanna_defensa ? L.campanna_defender : L.campanna_entrar, _destacado ? ui_verde : ui_gris) and _destacado
						_entrar = a
					ypos += text_y + 10
					if world_mejora[a] < CAMPANNA_MEJORA_MAX{
						_destacado = campanna_mejorable(a)
						if draw_boton(xpos, ypos, $"{L.campanna_mejorar}:" + campanna_texto_recursos(world_produccion_id[a], campanna_mejora_costo(a),, true,, false), _destacado ? ui_azul : ui_gris) and _destacado
							mejorar_territorio(a)
					}
				}
			}
		}
		_texto = ""
		if campanna_mensaje = CAMPANNA_MENSAJE_NINGUNO{
			#region Tips
				if campanna_defensa = -1 and campanna_tip = -1{
					if not tip_visto[TIP_CAMPANNA] and (world_nivel > 2 or _paso = TUTORIAL_CAMPANNA_ABRIR)
						tip_marcar(TIP_CAMPANNA)
					if not campanna_panel and not (tip_visto[TIP_IMPERIO] and tip_visto[TIP_CAPITAL])
						for(a = array_length(world_enemigo) - 1; a >= 0; a--)
							if world_enemigo[a] and world_visible[a] > 0 and icosaedro_z[a] > TIP_FRENTE{
								if not tip_visto[TIP_IMPERIO]
									campanna_tip = TIP_IMPERIO
								else if a = CAMPANNA_CAPITAL_ENEMIGA
									campanna_tip = TIP_CAPITAL
								if campanna_tip != -1{
									tip_marcar(campanna_tip)
									break
								}
							}
				}
			#endregion
			if campanna_defensa != -1
				_texto = L.campanna_bajo_ataque
			else if campanna_tip != -1{
				_texto = consejos_texto[CONSEJOS_FIJOS + campanna_tip, 0]
				_cerrar = true
			}
			else if _paso != TUTORIAL_CAMPANNA_NINGUNO
				_texto = array_get([L.campanna_tutorial_abrir, L.campanna_tutorial_horno, L.campanna_tutorial_rifle, L.campanna_tutorial_turno, L.campanna_tutorial_cerrar, L.campanna_tutorial_atacar], _paso - 1)
		}
		if _texto != ""{
			b = room_width - 260 - _cerrar * TIP_CERRAR
			ypos = room_height - 120 - max(string_height_ext(_texto, -1, b), _cerrar * (ui_height + tip_boton))
			draw_set_color(ui_fondo)
			draw_set_alpha(0.85)
			draw_rectangle(120, ypos - 10, room_width - 120, room_height - 110, false)
			draw_set_alpha(1)
			draw_set_color(ui_texto)
			draw_rectangle(120, ypos - 10, room_width - 120, room_height - 110, true)
			draw_text_ext(130, ypos, _texto, -1, b)
			if _cerrar and draw_boton_tip(room_width - 130, ypos)
				campanna_tip = -1
		}
		if campanna_mensaje != CAMPANNA_MENSAJE_NINGUNO{
			_texto = campanna_mensaje = CAMPANNA_MENSAJE_VICTORIA ? L.campanna_victoria : L.campanna_derrota
			b = string_height_ext(_texto, -1, 600)
			ypos = room_height / 2 - b / 2 - 40
			draw_set_color(ui_fondo)
			draw_set_alpha(0.9)
			draw_rectangle(room_width / 2 - 320, ypos - 20, room_width / 2 + 320, ypos + b + 100, false)
			draw_set_alpha(1)
			draw_set_color(ui_texto)
			draw_rectangle(room_width / 2 - 320, ypos - 20, room_width / 2 + 320, ypos + b + 100, true)
			draw_set_halign(fa_center)
			draw_text_ext(room_width / 2, ypos, _texto, -1, 600)
			if draw_boton(room_width / 2, ypos + b + 30, campanna_mensaje = CAMPANNA_MENSAJE_VICTORIA ? L.win_seguir_jugando : L.campanna_reiniciar, campanna_mensaje = CAMPANNA_MENSAJE_VICTORIA ? ui_verde : ui_rojo){
				if campanna_mensaje = CAMPANNA_MENSAJE_VICTORIA{
					campanna_mensaje = CAMPANNA_MENSAJE_NINGUNO
					guardar_campanna()
				}
				else
					reiniciar_campanna()
			}
			draw_set_halign(fa_left)
		}
		if campanna_panel
			draw_text_background(mouse_x + 20, mouse_y, sprite_boton_text)
		if _entrar != -1
			entrar_territorio(_entrar)
		update_cursor()
	}
}