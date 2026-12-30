var _frame_time = 0, a = 0, b = 0, c = 0, aa = 0, bb = 0, xpos = 0, ypos = 0, buffer = -1, i = 0, j = 0, _parpadeo = 0, len = 0, index = 0, aaa = 0
var bbb = 0, center_x = 0, center_y = 0, alert_count = 0, _jugador = 0, proceso = 0, d = 0, dir = 0, luz_alpha = 0, xmouse = 0, ymouse = 0, _index = 0
var _alto = 0, _x = 0, _y = 0, mx = 0, my = 0, temp_image = -1, temp_mina = 0, temp_maxa = 0, temp_minb = 0, temp_maxb = 0, temp_a = 0, temp_b = 0
var rot4 = 0, rot0 = 0, rot5 = 0, color = 0, halign = 0, alc = 0, select = 0, capacidad = 0, _perdida = 0, minx = 0, miny = 0, maxx = 0, maxy = 0, xx = 0
var yy = 0, chunk_mx = 0, chunk_my = 0, min_dis = 900, dis = 0, _color = 0, _size = 0, _size_sqr = 0, _size_sqrx = 0, _size_sqry = 0, len_2 = 0, angle = 0
var _rueda_dis = 0, _tecla = 0, frame_time = 0, _slot = 0, temp_time = 0, seg = 0, _sprite = 0, sec = 0, temp_prod = 0, temp_cons = 0, temp_perd = 0
var max_width = 0, pos = 0, max_height = 0, flag = false, show_humo = false, outside = false, prev_change = false, flag_rss = false, _comprable = false
var flag_dron = false, right_clicked = false, _brillo = false, just_pressed = false, temp_text = "", _titulo = "", _texto = "", _file_name = ""
var _rivales = array_create(0, 0)
var temp_text_2 = "", _atajo = "", temp_text_right = "", temp_complex = array_create(0, 0), temp_array_real = array_create(0, 0)
var chunk = array_create(0, null_edificio), _repair_array = array_create(0, 0), temp_complex_mouse = array_create(0, 0)
var temp_array_bool = array_create(0, false), size = array_create(0, 0), temp_array_coord = array_create(0, 0), temp_coord = array_create(0, 0)
var temp_coord_2 = array_create(0, 0), temp_array_dron = array_create(0, null_dron), next_chunk_x = array_create(0, 0), next_chunk_y = array_create(0, 0)
var _coordenadas = array_create(0, 0), show_array = array_create(0, array_create(0, 0)), edificio = null_edificio, edificio_2 = null_edificio
var dron = null_dron, municion = null_municion, caida = null_caida, efecto = null_efecto, humo = null_humo, fuego = null_fuego, temp_luz = {x : 0, y : 0, a : 0, b : 0, r : 0}
var _edificio = null_edificio, _final = null_edificio, _nucleo = null_edificio, temp_edificio = null_edificio, temp_blueprint = null_blueprint
var red = null_red, flujo = null_flujo, _reconstruible = {_comprable : false, motivo : ""}, min_dron = null_dron, temp_edificio_2 = null_edificio
#region Pre-event
	if debug_frame_time
		_frame_time = get_timer()
	mina = max(0, floor(camx / zoom / 48 - 0.5))
	minb = max(0, floor(camy / zoom / 14) - 1)
	maxa = min(xsize, ceil(1 + (camx + room_width) / zoom / 48))
	maxb = min(ysize, ceil(1 + (camy + room_height) / zoom / 14))
	min_chunka = max(0, floor(mina / CHUNK_WIDTH))
	min_chunkb = max(0, floor(minb / CHUNK_HEIGHT))
	max_chunka = min(ceil(maxa / CHUNK_WIDTH), chunk_xsize)
	max_chunkb = min(ceil(maxb / CHUNK_HEIGHT), chunk_ysize)
	world_minx = camx / zoom
	world_maxx = (camx + room_width) / zoom
	world_miny = camy / zoom
	world_maxy = (camy + room_height) / zoom
	if keyboard_check_pressed(vk_f4){
		keyboard_clear(vk_f4)
		window_set_fullscreen(not window_get_fullscreen())
		save_setting("", "fullscreen", window_get_fullscreen())
	}
	prev_get_keyboard_string = get_keyboard_string
	card_count = 0
#endregion
_parpadeo = abs(sin(image_index / 20))
if FIRST_TIME{
	menu_first_time()
	exit
}
if menu = MENU_PRINCIPAL{
	menu_principal()
	exit
}
if menu = MENU_EDITOR{
	menu_editor()
	exit
}
if menu = MENU_CAMPANNA{
	menu_campanna()
	exit
}
//Dibujo
if menu = MENU_JUEGO or menu = MENU_EDITOR_JUEGO{
	dibujar_fondo()
	if mision_actual >= 0 and win = 0 and pausa != 1
		for(a = array_length(mision.tiles) - 1; a >= 1; a -= 2){
			temp_complex = abtoxy(mision.tiles[a - 1], mision.tiles[a])
			draw_sprite_off(spr_hexagono, 0, temp_complex[0], temp_complex[1],,,,, abs(sin(image_index / 20)))
		}
	for(a = min_chunka; a < max_chunka; a++)
		for(b = min_chunkb; b < max_chunkb; b++)
			for(c = array_length(chunk_explosion[# a, b]) - 1; c >= 0; c--)
				draw_sprite_off(spr_explosion_mark, 0, chunk_explosion[# a, b][c].x, chunk_explosion[# a, b][c].y,,, chunk_explosion[# a, b][c].rot,, 0.3)
	dibujar_edificios()
	show_humo = (grafic_humo and pausa = 0 and enciclopedia = 0 and ((image_index mod 5) = 0))
	//Dibujo Secundario
	for(a = min_chunka; a < max_chunka; a++)
		for(b = min_chunkb; b < max_chunkb; b++){
			chunk = chunk_edificios_draw[# a, b]
			for(c = array_length(chunk) - 1; c >= 0; c--){
				edificio = chunk[c]
				index = edificio.index
				aa = edificio.x
				bb = edificio.y
				aaa = aa * zoom - camx
				bbb = bb * zoom - camy
				center_x = edificio.center_x
				center_y = edificio.center_y
				alert_count = 0
				_jugador = edificio.jugador
				//Recursos sobre caminos
				if tag_camino_o_tunel[index] and edificio.carga_total > 0{
					proceso = edificio_proceso[index]
					d = 1.2 * (max(edificio.proceso, edificio.waiting * proceso) - proceso / 2) * 24 / proceso
					draw_sprite_off(recurso_sprite[edificio.carga_id], 0, aa + d * edificio.array_real[0], bb + d * edificio.array_real[1])
				}
				//Munición armas
				else if tag_municion_armas[index] and edificio.carga_total = 0{
					draw_sprite_off(spr_ammo, 0, aa, bb - TILE_WIDTH * ++alert_count)
					draw_sprite_off(spr_falta, 0, aa, bb - TILE_WIDTH * alert_count)
				}
				//Dibujo de los links eléctricos
				else if edificio_energia[index]{
					if grafic_energia{
						draw_set_color(ui_color_energia)
						for(d = array_length(edificio.energia_link) - 1; d >= 0; d--){
							edificio_2 = edificio.energia_link[d]
							draw_line_off(center_x, center_y, edificio_2.center_x, edificio_2.center_y)
						}
					}
					if edificio.red.generacion = 0 and edificio.red.bateria = 0 and edificio.energia_consumo_max > 0{
						draw_sprite_off(spr_energia, 1, aa, bb - TILE_WIDTH * ++alert_count)
						draw_sprite_off(spr_falta, 0, aa, bb - TILE_WIDTH * alert_count)
					}
				}
				//Receta planta química
				if index = id_planta_quimica and edificio.select >= 0
					draw_sprite_off(planta_quimica_sprite[edificio.select], 0, aa, bb)
				//Humo
				if show_humo and tag_generadores_de_humo[index]{
					if image_index & 3 and ((tag_generadores_de_humo_combustion[index] and edificio.fuel > 0) or
						(index = id_generador_geotermico and (edificio.flujo.liquido != -1 and tag_liquido_agua[edificio.flujo.liquido])) or
						(index = id_refineria_de_petroleo and edificio.flujo.liquido = idl_petroleo and edificio.red.eficiencia > 0)){
						dir = viento_dir + random_range(-pi / 4, pi / 4)
						array_push(humos, add_particula(center_x, center_y, edificio.a, edificio.b, cos(dir) * viento_mag, sin(dir) * viento_mag, irandom_range(70, 100)))
					}
				}
				//Mensajes
				if index = id_mensaje{
					draw_set_halign(fa_center)
					draw_text_background(aaa, bbb + 20, texto_escapar(edificio.variables[0]))
					draw_set_halign(fa_left)
				}
				//Planta de Reciclaje
				else if tag_dron_encima[index] and edificio.select >= 0{
					if edificio.mode
						draw_sprite_off(edificio_sprite[edificio.select], 0, center_x, center_y, 0.8, 0.8,,, 0.5)
					else
						draw_sprite_off(dron_sprite[edificio.select], 0, center_x, center_y,,,,, 0.5)
				}
				//Dibujo falta líquido
				if tag_liquido_obligatorio[index]{
					if edificio.flujo_consumo_max > 0 and not array_contains(edificio_flujo_liquido[index], edificio.flujo.liquido){
						draw_sprite_off(liquido_sprite[edificio_flujo_liquido[index, (image_index / 300) mod array_length(edificio_flujo_liquido[index])]], 0, aa, bb - TILE_WIDTH * ++alert_count)
						draw_sprite_off(spr_falta, 0, aa, bb - TILE_WIDTH * alert_count)
					}
				}
				draw_vida(aaa, bbb, edificio.vida, edificio_vida[index])
				//Dibujo estados
				if _jugador != jugador
					draw_edificio_borde(edificio, EQUIPO_COLOR[_jugador])
				if info and edificio.waiting{
					draw_set_color(ui_color_lava)
					draw_circle_off(aa, bb + 16, 4, false)
				}
				if edificio.idle{
					draw_set_color(ui_boton_rojo)
					draw_circle_off(aa, bb + 8, 4, false)
				}
				if cheat and IA and index = id_nucleo and edificio.jugador = JUGADOR_IA{
					temp_text = $"{ia_personalidad.nombre}, nivel {ia_nivel}\n"
					len = array_length(ia_queue)
					for(i = 0; i < len; i++){
						temp_text += $"{i + 1}. "
						if ia_queue[i, 0] = ia_queue_producir
							temp_text += $"Producir más {recurso_nombre[ia_queue[i, 1]]}"
						else if ia_queue[i, 0] = ia_queue_investigar
							temp_text += $"Investigar {edificio_nombre[ia_queue[i, 1]]}"
						else if ia_queue[i, 0] = ia_queue_defender
							temp_text += "Aumentar defensas"
						else if ia_queue[i, 1] = IA_MEJORAR_ENERGIA
							temp_text += "Ampliar energía"
						else
							temp_text += "Mejorar cintas"
						temp_text += "\n"
					}
					if array_length(ia_build_queue) > ia_build_pos and ia_build_queue[ia_build_pos, 0] >= 0
						temp_text += $"construyendo: {edificio_nombre[ia_build_queue[ia_build_pos, 0]]}: {ia_build_pos}/{array_length(ia_build_queue)}\n"
					for(i = 0; i < rss_max; i++)
						if jugador_recursos[JUGADOR_IA, i] > 0
							temp_text += $"{recurso_nombre[i]}: {jugador_recursos[JUGADOR_IA, i]} (+{round(ia_ritmo[i])}/min)\n"
					draw_text_background(center_x, center_y, temp_text)
				}
			}
		}
	for(a = array_length(caidas) - 1; a >= 0; a--){
		caida = caidas[a]
		if tag_dron_marino[caida.index] and caida.x >= world_minx and caida.y >= world_miny and caida.x <= world_maxx and caida.y <= world_maxy
			draw_dron(caida, EQUIPO_COLOR[caida.jugador],,, caida.time / HUNDIMIENTO_TIEMPO)
	}
	//Dibujo Drones
	for(a = array_length(drones_no_aereos) - 1; a >= 0; a--){
		dron = drones_no_aereos[a]
		if dron.a >= mina and dron.b >= minb and dron.a < maxa and dron.b < maxb
			draw_dron(dron, EQUIPO_COLOR[dron.jugador])
		else
			draw_away(dron.x, dron.y, EQUIPO_COLOR[dron.jugador])
	}
	//Munición
	for(a = array_length(municiones) - 1; a >= 0; a--){
		municion = municiones[a]
		if municion.tipo = municion_tipo_mortero{
			if municion.x >= world_minx and municion.y >= world_miny and municion.x <= world_maxx and municion.y <= world_maxy{
				dis = MORTERO_SOMBRA * municion.dis * (municion.dis_max - municion.dis) / municion.dis_max
				draw_set_color(c_black)
				draw_set_alpha(0.4)
				draw_circle_off(municion.x + dis, municion.y + dis, MORTERO_BALA, false)
				draw_set_alpha(1)
				draw_circle_off(municion.x, municion.y, MORTERO_BALA + 1, false)
				draw_set_color(c_yellow)
				draw_circle_off(municion.x, municion.y, MORTERO_BALA, false)
			}
		}
		else if municion.tipo != municion_tipo_gas{
			if municion.x >= world_minx and municion.y >= world_miny and municion.x <= world_maxx and municion.y <= world_maxy{
				draw_set_color(c_black)
				draw_circle_off(municion.x, municion.y, 2, false)
				draw_set_color(c_yellow)
				draw_line_off(municion.origen_x, municion.origen_y, municion.x, municion.y)
			}
			if municion.rastreador and (image_index mod 10) < 5{
				draw_set_color(c_red)
				draw_set_alpha(0.3)
				draw_circle_off(municion.x, municion.y, 10, false)
				draw_set_alpha(1)
			}
		}
	}
	//Efectos estáticos
	for(a = array_length(efectos) - 1; a >= 0; a--){
		efecto = efectos[a]
		if efecto.x >= world_minx and efecto.y >= world_miny and efecto.x <= world_maxx and efecto.y <= world_maxy
			draw_sprite_off(efecto.sprite, efecto.subsprite, efecto.x, efecto.y)
		efecto.subsprite += efecto.frame_speed
		if --efecto.tiempo <= 0{
			swap_pop(efectos, a)
		}
	}
	for(a = array_length(caidas) - 1; a >= 0; a--){
		caida = caidas[a]
		if dron_aereo[caida.index] and caida.x >= world_minx and caida.y >= world_miny and caida.x <= world_maxx and caida.y <= world_maxy
			draw_dron(caida, EQUIPO_COLOR[caida.jugador], lerp(CAIDA_ESCALA, 1, caida.time / CAIDA_TIEMPO), DRON_SOMBRA * caida.time / CAIDA_TIEMPO)
	}
	//Humo
	for(a = array_length(humos) - 1; a >= 0; a--){
		humo = humos[a]
		if humo.a >= mina and humo.b >= minb and humo.a < maxa and humo.b < maxb{
			draw_sprite_off(spr_blur_32, 0, humo.x, humo.y)
			humo.x += humo.hmove
			humo.y += humo.vmove
			humo.hmove *= 0.99
			humo.vmove *= 0.99
		}
		if --humo.time <= 0{
			swap_pop(humos, a)
		}
	}
	//Fuego
	draw_set_alpha(0.4)
	for(a = array_length(fuegos) - 1; a >= 0; a--){
		fuego = fuegos[a]
		if fuego.a >= mina and fuego.b >= minb and fuego.a < maxa and fuego.b < maxb{
			draw_set_color(fuegos_color[fuego.time])
			draw_circle_off(fuego.x, fuego.y, 10, false)
			fuego.x += fuego.hmove
			fuego.y += fuego.vmove
			fuego.hmove *= 0.9
			fuego.vmove *= 0.9
			if random(1) < 0.05 and grafic_humo
				array_push(humos, add_particula(fuego.x, fuego.y, fuego.a, fuego.b, random_range(-1, 1), random_range(-1, 1), 15))
		}
		if --fuego.time <= 0{
			swap_pop(fuegos, a)
			if grafic_humo and fuego.a >= mina and fuego.b >= minb and fuego.a < maxa and fuego.b < maxb
				array_push(humos, add_particula(fuego.x, fuego.y, fuego.a, fuego.b, random_range(-1, 1), random_range(-1, 1), 15))
		}
	}
	draw_set_alpha(1)
	//Drones aereos
	for(a = array_length(drones_aereos) - 1; a >= 0; a--){
		dron = drones_aereos[a]
		if dron.a >= mina and dron.b >= minb and dron.a < maxa and dron.b < maxb
			draw_dron(dron, EQUIPO_COLOR[dron.jugador])
		else
			draw_away(dron.x, dron.y, EQUIPO_COLOR[dron.jugador])
	}
	for(a = array_length(drones) - 1; a >= 0; a--){
		dron = drones[a]
		if dron.a >= mina and dron.b >= minb and dron.a < maxa and dron.b < maxb
			draw_vida(dron.x * zoom - camx, dron.y * zoom - camy, dron.vida, dron.vida_max)
	}
	//Reconstruir
	if reparando{
		_repair_array = repair_array[jugador]
		len = array_length(_repair_array)
		for(a = 0; a < len; a += REPAIR_SIZE){
			aa = _repair_array[a]
			bb = _repair_array[a + 1]
			if aa >= mina and bb >= minb and aa <= maxa and bb <= maxb
				draw_edificio(pre_abtox[# aa + 1, bb + 1], pre_abtoy[# aa + 1, bb + 1], _repair_array[a + 2], _repair_array[a + 3], 0.5)
		}
	}
	//Luz
	if energia_solar < 1{
		luz_alpha = 0.6 * (1 - energia_solar)
		if grafic_luz{
			if not surface_exists(light_surface)
				light_surface = surface_create(room_width, room_height)
			surface_set_target(light_surface)
			draw_clear_alpha(c_black, 1)
			gpu_set_blendmode(bm_subtract)
			for(a = array_length(luces) - 1; a >= 0; a--){
				temp_luz = luces[a]
				if temp_luz.a > mina and temp_luz.b > minb and temp_luz.a < maxa and temp_luz.b < maxb{
					draw_sprite_off(spr_blur_32, 0, temp_luz.x, temp_luz.y, temp_luz.r, temp_luz.r, 0, c_white, 1)
				}
			}
			gpu_set_blendmode(bm_normal)
			surface_reset_target()
			draw_set_alpha(luz_alpha)
			draw_surface(light_surface, 0, 0)
			draw_set_alpha(1)
		}
		else{
			draw_set_alpha(luz_alpha)
			draw_set_color(c_black)
			draw_rectangle(0, 0, room_width, room_height, false)
			draw_set_alpha(1)
		}
	}
	//Clima
	if clima_step < clima
		clima_step += 0.01
	else if clima_step > clima
		clima_step -= 0.01
	if clima_step > 0{
		if bioma = bioma_desierto{
			draw_set_color(#C2B280)
			draw_set_alpha(0.06 * clima_step)
			a = 2 * irandom(99)
			clima_array[a] = irandom(room_width)
			clima_array[a + 1] = irandom(room_height)
			clima_array[a + 2] = irandom_range(100, 200)
			for(a = 0; a < 198; a += 3){
				clima_array[a] -= 20
				draw_circle(clima_array[a], clima_array[a + 1], clima_array[a + 2], false)
			}
			draw_set_alpha(0.6 * clima_step)
		}
		if bioma = bioma_nieve{
			draw_set_color(c_white)
			draw_set_alpha(0.5 * clima_step)
			repeat(100){
				a = irandom(room_width)
				b = irandom(room_height)
				c = irandom_range(20, 40)
				draw_line(a, b, a - sqrt(2) * c * zoom, b + sqrt(2) * c * zoom)
			}
			draw_clima_nubes()
		}
		else if bioma = bioma_pradera{
			draw_set_color(c_blue)
			draw_set_alpha(1)
			a = 2 * irandom(49)
			clima_array[a] = irandom(room_width)
			clima_array[a + 1] = irandom(room_height)
			for(a = 0; a < 100; a += 2){
				clima_array[a] -= 10 * sqrt(2)
				clima_array[a + 1] += 20
				draw_line(clima_array[a], clima_array[a + 1], clima_array[a] - 10 * sqrt(2), clima_array[a + 1] + 20)
			}
			draw_set_color(c_gray)
			draw_clima_nubes()
			draw_set_color(c_black)
		}
		else if bioma = bioma_archipielago{
			draw_set_color(c_black)
			draw_set_alpha(CLIMA_ALPHA_ARCHIPIELAGO * clima_step)
		}
		draw_rectangle(0, 0, room_width, room_height, false)
		draw_set_alpha(clima_step)
		draw_sprite_stretched(spr_vineta, 0, 0, 0, room_width, room_height)
		draw_set_alpha(1)
	}
	draw_set_color(c_black)
	draw_set_halign(fa_left)
	draw_set_valign(fa_top)
	if mision_actual >= 0 and win = 0 and pausa != 1
		draw_mision_texto()
	draw_set_halign(fa_center)
	temp_text = ""
	b = 0
	for(a = 0; a < rss_max; a++)
		if jugador_recursos[jugador, rss_sort[a]] != 0{
			if ++b & 1
				temp_text += "\n"
			temp_text += $"{texto_sprite(recurso_sprite[rss_sort[a]])} {jugador_recursos[jugador, rss_sort[a]]} "
		}
	if temp_text != ""
		draw_text_background(room_width / 2, 0, temp_text)
	draw_set_halign(fa_left)
	if sonido and random(1) < 0.1{
		a = irandom_range(mina, maxa - 1)
		b = irandom_range(minb, maxb - 1)
		if terreno[# a, b] = idt_lava
			sound_play(snd_lava, pre_abtox[# a + 1, b + 1], pre_abtoy[# a + 1, b + 1], 0.5)
	}
	sprite_boton_text = ""
	clic_sound = false
	if menu = MENU_EDITOR_JUEGO{
		draw_set_halign(fa_right)
		if jugador = JUGADOR_IA and draw_boton(room_width - (DEVISE ? 40 : 104), 20, L.enemigo, ui_rojo)
			jugador = 2
		else if jugador = 2 and draw_boton(room_width - (DEVISE ? 40 : 104), 20, L.aliado, ui_verde)
			jugador = JUGADOR_IA
		draw_set_halign(fa_left)
		if not DEVISE and not grafic_hideui and win = 0 and pausa != 1 and draw_sprite_boton(spr_ajustes, 0, room_width - 64, 0, 64, 64){
			pausa = 1
			clear_edit()
		}
	}
}
////Pausa - Menú
if pausa = 1 and menu_pausa()
	exit
//Solo pausa
if pausa = 2{
	image_index--
	draw_set_color(ui_texto)
	draw_set_halign(fa_center)
	draw_set_font(font_titulo)
	draw_text(room_width / 2, 100, L.pausa)
	draw_set_halign(fa_left)
	draw_set_font(font_normal)
}
xmouse = (mouse_x + camx) / zoom
ymouse = (mouse_y + camy) / zoom
#region Tips
	if menu = MENU_JUEGO and win = 0 and input_layer = 0 and not REPRODUCIENDO and not grafic_hideui{
		#region Buscar un desencadenante
			if tip_actual = -1 and --tip_espera <= 0 and tip_pendientes > 0{
				#region Situación del jugador
					if (build_index = id_tuberia or build_index = id_deposito) and not tip_visto[TIP_LIQUIDO] and array_length(liquido_choose_array) > 1 and liquido_choose_array[0] != liquido_choose_array[1]
						tip_actual = TIP_LIQUIDO
					else if build_index = id_ensambladora and not tip_visto[TIP_MODULOS] and (edificio_tecnologia[jugador, id_modulo] or not tecnologia)
						tip_actual = TIP_MODULOS
					else if not tip_visto[TIP_RECONSTRUIR] and array_length(repair_array[jugador]) > 0
						tip_actual = TIP_RECONSTRUIR
					else if not tip_visto[TIP_MULA] and array_length(drones_jugador_index[jugador, idd_mula]) > 0 and drones_jugador_index[jugador, idd_mula][0].target = null_edificio
						tip_actual = TIP_MULA
					else if not tip_visto[TIP_CLIMA] and clima
						tip_actual = TIP_CLIMA
					else if not tip_visto[TIP_INUTIL]
						for(a = rss_max - 1; a >= 0; a--)
							if tag_recurso_inutil[a] and recursos_obtenidos[a] + recursos_obtenidos_time_temp[a] > 0 and not (mision_actual >= 0 and mision.objetivo = idm_conseguir and mision.target_id = a){
								tip_actual = TIP_INUTIL
								break
							}
				#endregion
				len = tip_actual = -1 ? array_length(edificios_totales) : 0
				repeat(min(TIP_EDIFICIOS, len)){
					tip_indice = (tip_indice + 1) mod len
					_edificio = edificios_totales[tip_indice]
					_index = _edificio.index
					if _edificio.jugador != jugador
						continue
					if not tip_visto[TIP_URANIO] and _edificio.carga[idr_uranio_bruto] > 0
						tip_actual = TIP_URANIO
					else if not tip_visto[TIP_AGOTADO] and _edificio.idle and tag_edificio_taladro[_index]
						tip_actual = TIP_AGOTADO
					else if not tip_visto[TIP_NUCLEAR] and _index = id_planta_nuclear and _edificio.fuel > 0 and (_edificio.flujo.liquido = -1 or not tag_liquido_agua[_edificio.flujo.liquido] or _edificio.flujo.eficiencia < 1)
						tip_actual = TIP_NUCLEAR
					else if _edificio.edificio_index < tip_inicio
						continue
					else if _index = id_bomba_hidraulica{
						if not tip_visto[TIP_AGUA_SALADA] and _edificio.liquido = idl_agua_salada
							tip_actual = TIP_AGUA_SALADA
					}
					else if _index = id_refineria_de_petroleo{
						if not tip_visto[TIP_REFINERIA]
							tip_actual = TIP_REFINERIA
					}
					else if _index = id_procesador{
						if not tip_visto[TIP_PROCESADOR]
							tip_actual = TIP_PROCESADOR
					}
					else if tag_edificio_fabrica_drones[_index]{
						if not tip_visto[TIP_ACUATICOS] and _edificio.array_real[2] = 1
							tip_actual = TIP_ACUATICOS
					}
					else if _index = id_cable{
						if not tip_visto[TIP_CABLES] and _edificio.red.generacion > ENERGIA_LIBRE
							tip_actual = TIP_CABLES
					}
					else if _index = id_horno{
						if not tip_visto[TIP_HORNO] and _edificio.fuel <= 0 and _edificio.carga[idr_carbon] = 0 and _edificio.carga[idr_compuesto_incendiario] = 0 and horno_receta_disponible(_edificio.carga)
							tip_actual = TIP_HORNO
					}
					else if tag_edificio_cinta[_index]{
						if not tip_visto[TIP_CINTA]{
							flag = false
							for(a = array_length(_edificio.inputs) - 1; a >= 0 and not flag; a--)
								flag = not tag_camino_o_tunel[_edificio.inputs[a].index]
							if flag{
								_final = _edificio
								repeat(TIP_LINEA){
									if not tag_camino_o_tunel[_final.index] or array_length(_final.outputs) != 1
										break
									_final = _final.outputs[0]
								}
								if not tag_camino_o_tunel[_final.index] and array_contains(_edificio.inputs, _final)
									tip_actual = TIP_CINTA
							}
						}
						if tip_actual = -1 and not tip_visto[TIP_ATASCO] and _edificio.waiting and _edificio.carga_total > 0{
							flag = array_length(_edificio.outputs) > 0
							for(a = array_length(_edificio.outputs) - 1; a >= 0 and flag; a--)
								flag = (_edificio.outputs[a].index != id_nucleo and _edificio.outputs[a].carga_max[_edificio.carga_id] = 0)
							if flag
								tip_actual = TIP_ATASCO
						}
					}
					if tip_actual = -1{
						if edificio_energia_consumo[_index] > 0{
							if not tip_visto[TIP_ENERGIA] and _edificio.red.generacion > 0
								tip_actual = TIP_ENERGIA
						}
						else if edificio_energia_consumo[_index] < 0{
							if not tip_visto[TIP_GENERADOR]{
								flag = true
								for(a = array_length(edificios_index[id_nucleo]) - 1; a >= 0 and flag; a--){
									_nucleo = edificios_index[id_nucleo, a]
									flag = (_nucleo.jugador != jugador or point_distance(_edificio.center_x, _edificio.center_y, _nucleo.center_x, _nucleo.center_y) > TIP_LEJOS)
								}
								if flag
									tip_actual = TIP_GENERADOR
							}
						}
					}
					if tip_actual != -1{
						tip_edificio = _edificio
						break
					}
				}
				if tip_actual != -1
					tip_marcar(tip_actual)
			}
		#endregion
		#region Mostrar el cuadro
			if tip_actual != -1{
				_titulo = consejos_nombre[CONSEJOS_FIJOS + tip_actual]
				_texto = consejos_texto[CONSEJOS_FIJOS + tip_actual, 0]
				_alto = texto_preparar(_texto, TIP_ANCHO - 2 * TIP_MARGEN).alto + ui_height + tip_boton + 3 * TIP_MARGEN
				_x = DEVISE ? (room_width - TIP_ANCHO) / 2 : TIP_X
				_y = room_height - TIP_ALTURA - _alto
				if tip_edificio.vida > 0
					draw_edificio_borde(tip_edificio, ui_color_energia)
				draw_set_color(ui_fondo)
				draw_set_alpha(TIP_OPACIDAD)
				draw_rectangle(_x, _y, _x + TIP_ANCHO, _y + _alto, false)
				draw_set_alpha(1)
				draw_set_color(ui_texto)
				draw_rectangle(_x, _y, _x + TIP_ANCHO, _y + _alto, true)
				draw_set_color(ui_color_energia)
				draw_text(_x + TIP_MARGEN, _y + TIP_MARGEN, _titulo)
				draw_set_color(ui_texto)
				draw_texto(_x + TIP_MARGEN, _y + ui_height + tip_boton + 2 * TIP_MARGEN, TIP_ANCHO - 2 * TIP_MARGEN, _texto)
				if draw_boton_tip(_x + TIP_ANCHO - TIP_MARGEN, _y + TIP_MARGEN){
					tip_actual = -1
					tip_edificio = null_edificio
					tip_espera = TIP_ESPERA
				}
				else if mouse_x > _x and mouse_y > _y and mouse_x < _x + TIP_ANCHO and mouse_y < _y + _alto{
					if DEVISE{
						if mouse_check_button_pressed(mb_left)
							mouse_clear(mb_left)
					}
					else
						toque_click(_x, _y, _x + TIP_ANCHO, _y + _alto)
					if mouse_check_button_pressed(mb_right)
						mouse_clear(mb_right)
				}
			}
		#endregion
	}
#endregion
//Editar edificio
if show_menu
	menu_editar_edificio()
//Terreno bajo el mouse
temp_complex_mouse = xytoab(xmouse, ymouse)
mx = temp_complex_mouse[0]
my = temp_complex_mouse[1]
if mx < 0 or my < 0 or mx >= xsize or my >= ysize{
	outside = true
	mx = clamp(mx, 0, xsize - 1)
	my = clamp(my, 0, ysize - 1)
}
if mx != prev_x or my != prev_y{
	prev_x = mx
	prev_y = my
	prev_change = true
}
edificio = edificio_id[# mx, my]
//Blueprint
if planeando{
	if keyboard_check_pressed(CONTROL_BLUEPRINT){
		ds_grid_clear(blueprint_grid, false)
		array_resize(blueprint, 0)
	}
	draw_set_halign(fa_center)
	if array_length(blueprint) = 0 and draw_boton(room_width / 2, 40, L.cargar_plano){
		get_file = 3
		input_layer = 1
		blueprints_files = scan_files("Blueprints/*.txt", fa_none)
		len = array_length(blueprints_image)
		for(a = 0; a < len; a++)
			if blueprints_image[a] != spr_null_image
				sprite_delete(blueprints_image[a])
		len = array_length(blueprints_files)
		for(a = 0; a < len; a++){
			temp_text = "Blueprints/" + file_format(blueprints_files[a])
			if file_exists(temp_text + ".png")
				temp_image = sprite_add(temp_text + ".png", 1, false, false, 0, 0)
			else
				temp_image = spr_null_image
			blueprints_image[a] = temp_image
		}
	}
	draw_set_halign(fa_left)
	temp_mina = max(mina, blueprint_mina)
	temp_maxa = min(maxa, blueprint_maxa + 1)
	temp_minb = max(minb, blueprint_minb)
	temp_maxb = min(maxb, blueprint_maxb + 1)
	for(a = temp_mina; a < temp_maxa; a++)
		for(b = temp_minb; b < temp_maxb; b++)
			if blueprint_grid[# a, b]
				draw_sprite_off(spr_hexagono, 0, pre_abtox[# a + 1, b + 1], pre_abtoy[# a + 1, b + 1],,,, ui_boton_azul, 0.5)
	if mouse_check_button_released(mb_left) and blueprint_mina <= blueprint_maxa{
		blueprint_safe = false
		blueprint_mod2 = (blueprint_minb & 1)
		blueprint = array_create(0, null_blueprint)
		temp_array_bool = array_create(array_length(edificios_totales), true)
		for(a = blueprint_mina; a <= blueprint_maxa; a++)
			for(b = blueprint_minb; b <= blueprint_maxb; b++)
				if blueprint_grid[# a, b] and edificio_bool[# a, b]{
					temp_edificio = edificio_id[# a, b]
					if temp_array_bool[temp_edificio.punteros[0]]{
						temp_array_bool[temp_edificio.punteros[0]] = false
						temp_a = blueprint_mina
						temp_b = blueprint_minb
						rot4 = real(floor((temp_edificio.b - blueprint_minb) / 2))
						rot0 = real(temp_edificio.a - blueprint_mina)
						rot5 = rot0
						temp_a += rot0
						temp_b += 2 * rot4
						if temp_a != temp_edificio.a or temp_b != temp_edificio.b
							for(i = 0; i < 6; i++){
								temp_complex = next_to(temp_a, temp_b, i)
								if temp_complex[0] = temp_edificio.a and temp_complex[1] = temp_edificio.b{
									if i = 0
										rot0++
									else if i = 2
										rot5--
									else if i = 3
										rot0--
									else if i = 5
										rot5++
									break
								}
							}
						temp_blueprint = {
							construible : true,
							a : real(temp_edificio.a - blueprint_mina),
							b : real(temp_edificio.b - blueprint_minb),
							index : real(temp_edificio.index),
							dir : real(temp_edificio.dir),
							rot0 : rot0,
							rot4 : rot4,
							rot5 : rot5
						}
						array_push(blueprint, temp_blueprint)
					}
				}
		if array_length(blueprint) > 0
			build_index = -1
		if not DEVISE{
			ds_grid_clear(blueprint_grid, false)
			blueprint_mina = infinity
			blueprint_maxa = 0
			blueprint_minb = infinity
			blueprint_maxb = 0
		}
	}
}
if pausa != 1 and get_file = 3{
	color = draw_get_color()
	halign = draw_get_halign()
	draw_set_color(ui_fondo)
	draw_rectangle(100, 100, room_width - 100, room_height - 100, false)
	draw_set_color(ui_texto)
	draw_rectangle(100, 100, room_width - 100, room_height - 100, true)
	if array_length(blueprints_files) = 0{
		draw_set_halign(fa_center)
		draw_text(room_width / 2, 150, L.menu_sin_blueprints)
	}
	else{
		xpos = 120
		ypos = 200
		for(i = 0; i < array_length(blueprints_files); i++){
			_file_name = file_format(blueprints_files[i])
			draw_set_color(ui_panel_secundario)
			draw_rectangle(xpos, ypos, xpos + 100, ypos + 100, false)
			if draw_sprite_boton(blueprints_image[i],, xpos, ypos, 100, 100, 1){
				get_file = 0
				input_layer = 0
				blueprint_safe = true
				build_index = -1
				buffer = buffer_load($"Blueprints\\{_file_name}.txt")
				len = real(buffer_read(buffer, buffer_u8))
				blueprint_mod2 = bool(buffer_read(buffer, buffer_bool))
				array_resize(blueprint, len)
				for(j = 0; j < len; j++){
					a = real(buffer_read(buffer, buffer_u8))
					b = real(buffer_read(buffer, buffer_u8))
					index = real(buffer_read(buffer, buffer_u8))
					dir = real(buffer_read(buffer, buffer_u8))
					rot0 = real(buffer_read(buffer, buffer_s16))
					rot4 = real(buffer_read(buffer, buffer_s16))
					rot5 = real(buffer_read(buffer, buffer_s16))
					temp_blueprint = {
						construible : true,
						a : a,
						b : b,
						index : index,
						dir : dir,
						rot0 : rot0,
						rot4 : rot4,
						rot5 : rot5
					}
					blueprint[j] = temp_blueprint
				}
				buffer_delete(buffer)
			}
			draw_set_color(ui_texto)
			draw_rectangle(xpos, ypos, xpos + 100, ypos + 100, true)
			if draw_sprite_boton(spr_basura,, xpos, ypos - 20,,, 1){
				file_delete($"Blueprints\\{_file_name}.txt")
				file_delete($"Blueprints\\{_file_name}.png")
				if blueprints_image[i] != spr_null_image
					sprite_delete(blueprints_image[i])
				array_delete(blueprints_files, i, 1)
				array_delete(blueprints_image, i, 1)
				break
			}
			draw_text(xpos + 20, ypos - 20, file_format(blueprints_files[i]))
			xpos += 120
			if (i mod 9) = 8{
				xpos = 120
				ypos += 150
			}
		}
	}
	draw_set_halign(fa_center)
	if draw_boton(room_width / 2, room_height - 150, L.volver,,,,, 1) or keyboard_check_pressed(CONTROL_MENU){
		keyboard_clear(CONTROL_MENU)
		get_file = 0
		input_layer = 0
	}
	draw_set_color(color)
	draw_set_halign(halign)
}
//Mostrar detalles de edificios al pasar el mouse_por encima
if pausa != 1 and not outside and not (show_menu and show_menu_build.index = id_procesador){
	//Mostrar terreno
	temp_text = $"{terreno_nombre[terreno[# mx, my]]}\n"
	if ore[# mx, my] >= 0
		temp_text += $"{texto_recurso(ore_recurso[ore[# mx, my]])}: {ore_amount[# mx, my]}\n"
	if edificio_bool[# mx, my]{
		index = edificio.index
		temp_text += $"{edificio_nombre[index]}\n"
		if edificio.jugador != jugador and menu = MENU_JUEGO and not cheat{
			if online and edificio.jugador > JUGADOR_IA
				temp_text += texto_escapar(server_jugadores_nombre[edificio.jugador - 2])
			else
				temp_text += (edificio.jugador = JUGADOR_SALVAJE) ? "SALVAJE\n" : $"{L.enemigo}\n"
		}
		else{
			//Blueprint
			if planeando and mouse_check_button(mb_left){
				if mouse_check_button_pressed(mb_left){
					blueprint_mina = infinity
					blueprint_maxa = 0
					blueprint_minb = infinity
					blueprint_maxb = 0
				}
				if not (mx = last_mx and my = last_my) and edificio.index != id_nucleo{
					size = edificio.coordenadas
					len = array_length(size)
					for(a = 0; a < len;){
						aa = size[a++]
						bb = size[a++]
						ds_grid_set(blueprint_grid, aa, bb, true)
						blueprint_mina = min(blueprint_mina, aa)
						blueprint_maxa = max(blueprint_maxa, aa)
						blueprint_minb = min(blueprint_minb, bb)
						blueprint_maxb = max(blueprint_maxb, bb)
					}
				}
				last_mx = mx
				last_my = my
			}
			if not edificio_inerte[index] and (edificio.punteros[ptre_activo] = -1 or edificio.eliminar){
				draw_sprite_off(spr_diseneabled, 0, edificio.center_x, edificio.center_y)
				if draw_boton(edificio.center_x * zoom - camx, edificio.center_y * zoom - camy, L.game_activar)
					set_edificio_instruccion(edificio, cambio_activar,, true)
			}
			//Seleccionar edificios
			if build_index = -1 and build_menu = 0 and input_layer = 0 and herramienta <= HERRAMIENTA_BARRA and (DEVISE ? mouse_check_button_pressed(mb_left) : toque_tap()){
				if puerto_carga_select > 0{
					mouse_clear(mb_left)
					if edificio != puerto_carga_link and edificio.vida > 0{
						if puerto_carga_select = 1{
							if array_contains(edificio_output_id[index], puerto_carga_rss) or edificio_output_all[index]{
								set_edificio_instruccion(puerto_carga_link, cambio_instrucciones_cambio_input, {instruccion : puerto_carga_instruccion, a : edificio.a, b : edificio.b}, true)
								puerto_carga_select = 2
							}
						}
						else{
							if (array_contains(edificio_input_id[index], puerto_carga_rss) and (index != id_bomba_hidraulica or edificio.mode)) or edificio_input_all[index]{
								set_edificio_instruccion(puerto_carga_link, cambio_instrucciones_cambio_output, {instruccion : puerto_carga_instruccion, a : edificio.a, b : edificio.b}, true)
								puerto_carga_select = 0
							}
						}
					}
				}
				if procesador_select != null_edificio{
					mouse_clear(mb_left)
					if procesador_select != edificio{
						set_edificio_instruccion(procesador_select, cambio_vincular, {desa : edificio.a, desb : edificio.b, instruccion : 0}, true)
						if not keyboard_check(vk_lshift)
							procesador_select = null_edificio
					}
				}
				else if tag_edificio_seteable[index] or tag_edificio_menu_propio[index]{
					mouse_clear(mb_left)
					deselect_drones()
					if index = id_silo_de_misiles and edificio.mode{
						if edificio.fuel = 0
							misil_set_target = edificio
					}
					else{
						show_menu = true
						show_menu_build = edificio
					}
				}
			}
			else if index = id_procesador{
				len = array_length(edificio.procesador_link)
				for(a = 1; a < len; a++){
					temp_edificio = edificio.procesador_link[a]
					draw_set_color(ui_boton_verde)
					draw_arrow_off(edificio.center_x, edificio.center_y, temp_edificio.center_x, temp_edificio.center_y, 8)
					draw_set_color(ui_fondo)
					draw_text_off((edificio.center_x + temp_edificio.center_x) / 2, (edificio.center_y + temp_edificio.center_y) / 2, a)
				}
			}
			if info{
				center_x = edificio.center_x
				center_y = edificio.center_y
				//Mostrar inputs
				draw_set_color(ui_boton_azul)
				for(a = array_length(edificio.inputs) - 1; a >= 0; a--){
					edificio_2 = edificio.inputs[a]
					draw_arrow_off(edificio_2.center_x, edificio_2.center_y, center_x, center_y, 12)
				}
				//Mostrar outputs
				draw_set_color(ui_boton_verde)
				for(a = array_length(edificio.outputs) - 1; a >= 0; a--){
					edificio_2 = edificio.outputs[a]
					draw_arrow_off(center_x, center_y, edificio_2.center_x, edificio_2.center_y, 12)
				}
			}
			//Mostrar carga
			if edificio.index = id_ensambladora and edificio.mode{
				temp_edificio = edificio.link
				flag = false
				draw_arrow_off(edificio.center_x, edificio.center_y, temp_edificio.center_x, temp_edificio.center_y, 4)
				for(a = 0; a < rss_max; a++)
					if (edificio.carga[a] + temp_edificio.carga[a]) > 0{
						if not flag{
							temp_text += $"{L.almacen_almacen}:\n"
							flag = true
						}
						temp_text += $"  {texto_recurso(a)}: {floor(edificio.carga[a] + temp_edificio.carga[a])}\n"
					}
			}
			else if edificio.carga_total > 0 and index != id_silo_de_misiles{
				flag = false
				for(a = 0; a < rss_max; a++)
					if edificio.carga[a] > 0{
						if not flag{
							temp_text += $"{L.almacen_almacen}:\n"
							flag = true
						}
						temp_text += $"  {texto_recurso(a)}: {floor(edificio.carga[a])}\n"
					}
				if info and edificio.carga_total > 0
					temp_text += $"    {L.almacen_total}: {floor(edificio.carga_total)}\n"
			}
			//Mostrar recursos subterraneos
			if tag_edificio_taladro_continuo[index]{
				if edificio.idle
					temp_text += $"{L.almacen_sin_recursos}\n"
				else{
					temp_array_real = array_create(1, 0)
					for(a = 0; a < rss_max; a++)
						temp_array_real[a] = 0
					len = array_length(edificio.coordenadas)
					for(a = 0; a < len;){
						aa = edificio.coordenadas[a++]
						bb = edificio.coordenadas[a++]
						if ore[# aa, bb] >= 0 and tag_ore_taladro[ore[# aa, bb]]
							temp_array_real[ore_recurso[ore[# aa, bb]]] += ore_amount[# aa, bb]
						else if terreno_recurso_bool[terreno[# aa, bb]] and index = id_taladro_electrico
							temp_array_real[terreno_recurso_id[terreno[# aa, bb]]] = -1
					}
					temp_text += texto_subsuelo(temp_array_real)
				}
			}
			else if index = id_taladro_de_explosion{
				if edificio.idle
					temp_text += $"{L.almacen_sin_recursos}\n"
				else{
					temp_array_real = array_create(1, 0)
					temp_array_coord = get_size(edificio.a, edificio.b, 0, 5)
					for(a = 0; a < rss_max; a++)
						temp_array_real[a] = 0
					len = array_length(temp_array_coord)
					for(a = 0; a < len;){
						aa = temp_array_coord[a++]
						bb = temp_array_coord[a++]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
							continue
						if ore[# aa, bb] >= 0
							temp_array_real[ore_recurso[ore[# aa, bb]]] += ore_amount[# aa, bb]
						else if terreno_recurso_bool[terreno[# aa, bb]]
							temp_array_real[terreno_recurso_id[terreno[# aa, bb]]] = -1
					}
					temp_text += texto_subsuelo(temp_array_real)
				}
			}
			//Mostrar combustión
			if tag_mostrar_combustion[index] or (index = id_bomba_hidraulica and edificio.mode)
				temp_text += $"{L.almacen_combustion}: {floor(edificio.fuel * LOGIC_DT)} s\n"
			//Mostrar rango de cables
			if index = id_cable{
				draw_set_color(ui_color_energia)
				draw_circle_off(edificio.center_x, edificio.center_y, CABLE_RANGE, true)
			}
			//Mostrar rango de torres
			if edificio_armas[index]{
				alc = edificio_alcance[index]
				draw_set_color(ui_texto)
				draw_circle_off(edificio.center_x, edificio.center_y, alc, true)
				if index = id_mortero
					draw_circle_off(edificio.center_x, edificio.center_y, 100, true)
				if edificio.target != null_dron
					draw_sprite_off(spr_target, 0, edificio.target.x, edificio.target.y)
				if info{
					draw_set_alpha(0.3)
					for(a = array_length(edificio.target_chunks) - 1; a >= 0; a--){
						temp_coord = edificio.target_chunks[a]
						temp_coord_2 = abtoxy(CHUNK_WIDTH * (temp_coord[0] + 1), CHUNK_HEIGHT * (temp_coord[1] + 1))
						temp_coord = abtoxy(CHUNK_WIDTH * temp_coord[0], CHUNK_HEIGHT * temp_coord[1])
						draw_rectangle_off(temp_coord[0], temp_coord[1], temp_coord_2[0], temp_coord_2[1], false)
					}
					draw_set_color(ui_fondo)
					temp_coord = abtoxy(CHUNK_WIDTH * edificio.chunk_x, CHUNK_HEIGHT * edificio.chunk_y)
					draw_rectangle_off(temp_coord[0], temp_coord[1], temp_coord[0] + CHUNK_WIDTH * 48, temp_coord[1] + CHUNK_HEIGHT * 14, false)
					draw_set_alpha(1)
				}
			}
			//Mostrar rutas de tuneles
			if tag_edificio_tunel[index]{
				if keyboard_check_pressed(CONTROL_ROTAR) and edificio.link != null_edificio{
					keyboard_clear(CONTROL_ROTAR)
					set_edificio_instruccion(edificio, cambio_rotar_tunel,, true)
				}
			}
			else if tag_dron_encima[index]{
				if tag_edificio_fabrica_drones[index] and edificio.select >= 0{
					temp_text += $"{L.game_creando_dron} {dron_nombre[edificio.select]} ({array_length(drones_jugador_index[edificio.jugador, edificio.select])}/{DRONES_TIPO + DRONES_MODULO * nucleos[edificio.jugador].modulo})\n"
					len = array_length(dron_precio_id[edificio.select])
					for(a = 0; a < len; a++)
						temp_text += $"  {texto_recurso(dron_precio_id[edificio.select, a])} {edificio.carga[dron_precio_id[edificio.select, a]]}/{dron_precio_num[edificio.select, a]}\n"
					if edificio.proceso > 0
						temp_text += $"  {L.game_creando_dron} {floor(100 * edificio.proceso / dron_time[edificio.select])}%\n"
					else if array_length(drones_jugador_index[edificio.jugador, edificio.select]) >= DRONES_TIPO + DRONES_MODULO * nucleos[edificio.jugador].modulo
						temp_text += $"  {L.game_limite_dron} ({array_length(drones_jugador_index[edificio.jugador, edificio.select])}/{DRONES_TIPO + DRONES_MODULO * nucleos[edificio.jugador].modulo})\n"
				}
				else if index = id_planta_de_reciclaje{
					draw_set_color(ui_color_reciclaje)
					draw_circle_off(edificio.center_x, edificio.center_y, PLANTA_RECICLAJE_RANGE, true)
					if edificio.select >= 0{
						if edificio.mode
							temp_text += $"{L.almacen_consumiendo} {edificio_nombre[edificio.select]}: {floor(100 * edificio.proceso / max(5, 5 * edificio_precio[edificio.select]))}%\n"
						else
							temp_text += $"{L.almacen_consumiendo} {dron_nombre[edificio.select]}: {floor(100 * edificio.proceso / dron_time[edificio.select])}%\n"
					}
				}
				draw_set_color(ui_boton_azul)
				for(a = array_length(edificio.inputs_carga) - 1; a >= 0; a--){
					temp_edificio = edificio.inputs_carga[a]
					draw_arrow_off(temp_edificio.center_x, temp_edificio.center_y, edificio.center_x, edificio.center_y, 10)
				}
				draw_set_color(ui_boton_verde)
				for(a = array_length(edificio.outputs_carga) - 1; a >= 0; a--){
					temp_edificio = edificio.outputs_carga[a]
					draw_arrow_off(edificio.center_x, edificio.center_y, temp_edificio.center_x, temp_edificio.center_y, 10)
				}
			}
			else if index = id_mensaje
				temp_text += $"{texto_escapar(edificio.variables[0])}\n"
			else if index = id_tuberia_subterranea and edificio.link != null_edificio{
				draw_set_color(ui_color_flujo)
				draw_line_off(edificio.center_x, edificio.center_y, edificio.link.center_x, edificio.link.center_y)
			}
			else if index = id_planta_quimica{
				if edificio.select = -1
					temp_text += $"{L.almacen_sin_receta}\n"
				else
					temp_text += $"{L.almacen_produciendo} {planta_quimica_receta[edificio.select]}\n  {planta_quimica_descripcion[edificio.select]}\n"
			}
			else if index = id_silo_de_misiles{
				select = edificio.select
				if select != -1{
					if edificio.mode
						temp_text += $"{misiles_nombre[select]} {L.misil_listo}\n"
					else
						temp_text += $"{L.fabricando} {misiles_nombre[select]}\n"
					len = array_length(misiles_precio_id[select])
					for(a = 0; a < len; a++)
						temp_text += $"  {texto_recurso(misiles_precio_id[select, a])}: {edificio.carga[misiles_precio_id[select, a]]}/{misiles_precio_num[select, a]}\n"
					temp_text += $"  {terreno_nombre[idt_petroleo]}: {misiles_petroleo[select] - edificio.array_real[0]}/{misiles_petroleo[select]}\n"
					if edificio.proceso > 0
						temp_text += $"  {floor(100 * edificio.proceso / edificio.array_real[1])}%\n"
				}
			}
			else if index = id_cinta_transportadora
				temp_text += $"{edificio.array_real[4]}\n"
			//Mostrar inputs
			if info and edificio.receptor{
				if edificio_input_all[index]
					temp_text += $"{L.almacen_acepta_todo}\n"
				else{
					for(a = 0; a < rss_max; a++)
						if edificio.carga_input[a]
							temp_text_2 += $"  {texto_recurso(a)}: {edificio.carga_max[a]}\n"
					if temp_text_2 != ""
						temp_text += $"{L.almacen_acepta}:\n{temp_text_2}"
				}
			}
			//Mostrar outputs
			if info and edificio.emisor{
				if edificio_output_all[index]
					temp_text += $"{L.almacen_entrega_todo}\n"
				else{
					temp_text_2 = ""
					for(a = 0; a < rss_max; a++)
						if edificio.carga_output[a]
							temp_text_2 += $"  {texto_recurso(a)}\n"
					if temp_text_2 != ""
						temp_text += $"{L.almacen_entrega}:\n{temp_text_2}"
				}
			}
			//Funcionando al x% de su capacidad
			if edificio_energia[index] or edificio_flujo[index]{
				red = edificio.red
				flujo = edificio.flujo
				if edificio_energia[index] and edificio_energia_consumo[index] > 0{
					if flujo.liquido != -1 and edificio_flujo_consumo[index] > 0 and tag_liquido_obligatorio[index]
						capacidad = min(clamp((red_produccion(red) + red.bateria) / max(red.consumo, 1), 0, 1), clamp((flujo.generacion + flujo.almacen) / max(flujo.consumo, 1), 0, 1))
					else
						capacidad = clamp((red_produccion(red) + red.bateria) / max(red.consumo, 1), 0, 1)
				}
				else
					capacidad = clamp((flujo.generacion + flujo.almacen) / max(flujo.consumo, 1), 0, 1)
				temp_text += $"{L.almacen_funcionando_al} {round(100 * capacidad)}% {L.almacen_de_su_capacidad}\n"
				//Mostrar red electrica
				if edificio_energia[index]{
					center_x = edificio.center_x
					center_y = edificio.center_y
					if edificio_energia_consumo[index] != 0{
						if edificio_energia_consumo[index] > 0
							temp_text += $"  {L.almacen_consumiendo} {edificio.energia_consumo} {texto_colorear(L.red_energia, "ui_color_energia")}\n"
						else
							temp_text += $"  {L.almacen_produciendo} {abs(edificio.energia_consumo)} {texto_colorear(L.red_energia, "ui_color_energia")}\n"
					}
					temp_text += $"  {red.promedio > 0 ? L.almacen_produciendo : L.almacen_consumiendo} {round(abs(red.promedio))} {texto_colorear(L.red_energia, "ui_color_energia")}\n"
					_perdida = red.generacion - red_produccion(red)
					if _perdida > 0
						temp_text += $"  {L.red_perdida}: {round(_perdida)} ({round(100 * _perdida / red.generacion)}%)\n"
					if red.bateria_max > 0
						temp_text += $"  {L.red_bateria}: {round(red.bateria)}/{round(red.bateria_max)}\n"
					if info
						temp_text += edificios_text(red.edificios)
					draw_set_color(ui_color_energia)
					for(a = array_length(edificio.energia_link) - 1; a >= 0; a--){
						edificio_2 = edificio.energia_link[a]
						draw_line_off(center_x, center_y, edificio_2.center_x, edificio_2.center_y)
					}
				}
				//Mostrar red de líquido
				if edificio_flujo[index]{
					temp_text += texto_flujo(edificio, flujo)
					if info
						temp_text += edificios_text(flujo.edificios)
					if array_length(edificio_flujo_liquido[index]) > 1{
						flujo = edificio.flujo_2
						temp_text += texto_flujo(edificio, flujo)
					}
				}
			}
			if info{
				for(a = 0; a < rss_max; a++)
					if edificio.carga[a] != 0{
						flag_rss = true
						break
					}
				if flag_rss{
					temp_text += L.almacen
					for(a = 0; a < rss_max; a++)
						if edificio.carga[a] != 0
							temp_text += $"  {texto_recurso(a)}: {edificio.carga[a]}\n"
				}
				if edificio_proceso[index] > 1
					temp_text += $"{L.almacen_proceso}: {floor(edificio.proceso)}/{edificio_proceso[index]}\n"
				temp_text += $"select: {edificio.select}, mode: {edificio.mode}, fuel: {edificio.fuel}, jugador: {edificio.jugador}\n"
				temp_text += $"carga_total: {edificio.carga_total}"
			}
		}
	}
	//Reconstruir edificios
	else if reparando and input_layer = 0{
		_repair_array = repair_array[jugador]
		len = array_length(_repair_array)
		for(a = 0; a < len; a += REPAIR_SIZE)
			if _repair_array[a] = mx and _repair_array[a + 1] = my{
				temp_text_2 = ""
				_comprable = true
				_index = _repair_array[a + 2]
				if not cheat{
					_reconstruible = check_reconstruible(mx, my, _index,, jugador)
					_comprable = _reconstruible._comprable
					temp_text_2 = _reconstruible.motivo
				}
				if not _comprable{
					temp_complex = abtoxy(mx, my)
					draw_sprite_off(spr_rojo, 0, temp_complex[0], temp_complex[1],,,,, 0.5)
					draw_text_background_off(temp_complex[0] + 20, temp_complex[1], temp_text_2)
				}
				else if mouse_check_button(mb_left)
					reconstruir(_repair_array, a, true)
				if mouse_check_button(mb_right)
					repair_cancel(mx, my, _repair_array)
				break
			}
	}
	//Seleccionar drones
	else if DEVISE and mouse_check_button_pressed(mb_left) and build_index = -1 and input_layer = 0{
		mx_clic = xmouse
		my_clic = ymouse
		clicked = true
	}
	if herramienta = HERRAMIENTA_COMANDO and mouse_check_button_pressed(mb_left) and input_layer = 0{
		mx_clic = xmouse
		my_clic = ymouse
		clicked = true
	}
	if (DEVISE or (toque_movido and not toque_ui and not android_zooming)) and mouse_check_button(mb_left) and clicked and build_index = -1 and not reparando and input_layer = 0{
		draw_set_alpha(0.5)
		draw_set_color(ui_fondo)
		draw_rectangle_off(mx_clic, my_clic, xmouse, ymouse, false)
		draw_set_color(EQUIPO_COLOR[jugador])
		minx = min(mx_clic, xmouse)
		miny = min(my_clic, ymouse)
		maxx = max(mx_clic, xmouse)
		maxy = max(my_clic, ymouse)
		for(a = array_length(drones_propios) - 1; a >= 0; a--){
			dron = drones_propios[a]
			if tag_dron_seleccionable[dron.index]{
				xx = dron.x
				yy = dron.y
				if xx > minx and yy > miny and xx < maxx and yy < maxy
					draw_circle_off(xx, yy, 30, true)
			}
		}
		draw_set_alpha(1)
	}
	if (DEVISE or (toque_movido and not toque_ui and not android_zooming)) and mouse_check_button_released(mb_left) and clicked and build_index = -1 and input_layer = 0{
		deselect_drones()
		minx = min(mx_clic, xmouse)
		miny = min(my_clic, ymouse)
		maxx = max(mx_clic, xmouse)
		maxy = max(my_clic, ymouse)
		for(a = array_length(drones_propios) - 1; a >= 0; a--){
			dron = drones_propios[a]
			if tag_dron_seleccionable[dron.index]{
				xx = dron.x
				yy = dron.y
				if xx > minx and yy > miny and xx < maxx and yy < maxy{
					array_push(selected_drones, dron)
					dron.selected = true
				}
			}
		}
		clicked = false
	}
	//Pasar dron
	chunk_mx = floor(mx / CHUNK_WIDTH)
	chunk_my = floor(my / CHUNK_HEIGHT)
	min_dron = null_dron
	next_chunk_x = ((mx mod CHUNK_WIDTH) > (CHUNK_WIDTH / 2)) ? [0, 1, 0, 1] : [0, -1, 0, -1]
	next_chunk_y = ((my mod CHUNK_HEIGHT) > (CHUNK_HEIGHT / 2)) ? [0, 0, 1, 1] : [0, 0, -1, -1]
	for(i = 0; i < 4; i++){
		aa = chunk_mx + next_chunk_x[i]
		bb = chunk_my + next_chunk_y[i]
		if aa < 0 or bb < 0 or aa >= chunk_xsize or bb >= chunk_ysize
			continue
		temp_array_dron = ds_grid_get(chunk_dron, aa, bb)
		len = array_length(temp_array_dron)
		for(a = 0; a < len; a++){
			dron = temp_array_dron[a]
			dis = point_distance(dron.x, dron.y, xmouse, ymouse)
			if dis < min_dis{
				min_dis = dis
				min_dron = dron
			}
		}
	}
	if min_dis < 30{
		dron = min_dron
		draw_set_color(EQUIPO_COLOR[jugador])
		draw_circle_off(dron.x, dron.y, 20, true)
		temp_text += $"{dron_nombre[dron.index]}\n"
		temp_text += $"{dron.jugador != jugador ? L.enemigo : L.aliado}\n"
		temp_text += $"vida: {dron.vida}/{dron.vida_max}\n"
		for(a = 0; a < rss_max; a++)
			if dron.carga[a] > 0{
				flag_dron = true
				break
			}
		if flag_dron{
			temp_text += $"{L.carga}:\n"
			for(a = 0; a < rss_max; a++)
				if dron.carga[a] > 0
					temp_text += $"  {texto_recurso(a)}: {floor(dron.carga[a])}\n"
		}
		temp_text += $"step: {dron.step}\n"
	}
	if input_layer = 0
		draw_text_background(0, 0, temp_text)
}
//Comandar drones
if array_length(selected_drones) > 0 and win = 0{
	right_clicked = DEVISE ? mouse_check_button_pressed(mb_right) : (herramienta = HERRAMIENTA_COMANDO and input_layer = 0 and toque_tap())
	for(a = array_length(selected_drones) - 1; a >= 0; a--){
		dron = selected_drones[a]
		draw_set_color(EQUIPO_COLOR[dron.jugador])
		draw_circle_off(dron.x, dron.y, 30, true)
		if dron.index = idd_mula and right_clicked{
			mouse_clear(mb_right)
			if edificio.index = id_puerto_de_carga
				mover_dron(dron, edificio.x, edificio.y, true)
			continue
		}
		if dron.modo = DRON_MOVER
			draw_sprite_off(spr_target, 0, dron.move_x, dron.move_y)
		if right_clicked and tag_dron_seleccionable[dron.index]{
			mouse_clear(mb_right)
			mover_dron(dron, xmouse, ymouse, true)
		}
		if dron.index = idd_minero{
			if dron.modo = DRON_MINAR{
				draw_sprite_off(spr_target, 0, dron.move_x, dron.move_y)
			}
			else if dron.target != null_edificio
				draw_sprite_off(spr_target, 0, dron.target.center_x, dron.target.center_y)
			if ore[# mx, my] >= 0
				draw_sprite(spr_minar, ore[# mx, my] = ido_uranio, mouse_x, mouse_y)
		}
		if dron.temp_target != null_edificio
			draw_sprite_off(spr_target, 0, dron.temp_target.center_x, dron.temp_target.center_y)
		if dron.target_dron != null_dron
			draw_sprite_off(spr_target, 0, dron.target_dron.x, dron.target_dron.y)
	}
}
//Seleccionar target edificio
if puerto_carga_select > 0 or (procesador_select != null_edificio) or (misil_set_target != null_edificio){
	draw_set_halign(fa_center)
	if puerto_carga_select > 0{
		temp_text = L.game_puerto_carga
		if puerto_carga_select = 1{
			for(a = 0; a < edificio_max; a++)
				if edificio_output_all[a] or array_contains(edificio_output_id[a], puerto_carga_rss){
					len = array_length(edificios_jugador_index[jugador, a])
					for(b = 0; b < len; b++){
						temp_edificio = edificios_jugador_index[jugador, a][b]
						if temp_edificio.a > mina and temp_edificio.b > minb and temp_edificio.a < maxa and temp_edificio.b < maxb
							draw_edificio_borde(temp_edificio, ui_boton_verde, _parpadeo)
					}
				}
		}
		else if puerto_carga_select = 2{
			temp_edificio_2 = edificio_id[# puerto_carga_link.instruccion[puerto_carga_instruccion, 1], puerto_carga_link.instruccion[puerto_carga_instruccion, 2]]
			draw_edificio_borde(temp_edificio_2, ui_boton_verde, 1)
			for(a = 0; a < edificio_max; a++)
				if edificio_input_all[a] or array_contains(edificio_input_id[a], puerto_carga_rss){
					len = array_length(edificios_jugador_index[jugador, a])
					for(b = 0; b < len; b++){
						temp_edificio = edificios_jugador_index[jugador, a][b]
						if temp_edificio.a > mina and temp_edificio.b > minb and temp_edificio.a < maxa and temp_edificio.b < maxb and temp_edificio != temp_edificio_2 and (a != id_bomba_hidraulica or temp_edificio.mode){
							draw_edificio_borde(temp_edificio, ui_boton_azul, _parpadeo)
							if temp_edificio = edificio
								draw_arrow_off(temp_edificio_2.center_x, temp_edificio_2.center_y, edificio.center_x, edificio.center_y, 8)
						}
					}
				}
		}
	}
	else if procesador_select != null_edificio{
		temp_text = L.game_vincular_procesador
		len = array_length(procesador_select.procesador_link)
		for(a = 1; a < len; a++){
			temp_edificio = procesador_select.procesador_link[a]
			draw_set_color(ui_boton_verde)
			draw_arrow_off(procesador_select.center_x, procesador_select.center_y, temp_edificio.center_x, temp_edificio.center_y, 8)
			draw_set_color(ui_fondo)
			draw_text_off((procesador_select.center_x + temp_edificio.center_x) / 2, (procesador_select.center_y + temp_edificio.center_y) / 2, a)
		}
	}
	else if misil_set_target != null_edificio
		temp_text = L.marcar_objetivo
	draw_text_background(room_width / 2, 100, temp_text)
	draw_set_halign(fa_left)
	if misil_set_target != null_edificio{
		if mouse_check_button_pressed(mb_left)
			set_edificio_instruccion(misil_set_target, cambio_silo_target, {_x : xmouse, _y : ymouse}, true)
		if mouse_check_button_pressed(mb_any){
			mouse_clear(mouse_lastbutton)
			misil_set_target = null_edificio
		}	
	}
	else if mouse_check_button_pressed(mb_any){
		mouse_clear(mouse_lastbutton)
		puerto_carga_select = 0
		procesador_select = null_edificio
	}
}
if sonido
	for(a = 0; a < SONIDOS_MAX; a++)
		volumen[a] = 0
#region Menú de edificios
	//ANDROID
	if not DEVISE and build_menu = 0 and build_index = -1 and pausa != 1{
		_brillo = mision_actual >= 0 and tag_mision_construir[mision.objetivo]
		_color = draw_get_color()
		if herramienta = HERRAMIENTA_CERRADA{
			if _brillo{
				draw_set_color(ui_boton_azul)
				draw_set_alpha(_parpadeo)
				draw_circle(room_width - 46, room_height - 46, 48, false)
				draw_set_alpha(1)
				draw_set_color(_color)
			}
			if draw_sprite_boton(spr_construir, 0, room_width - 80, room_height - 80, 68, 68){
				herramienta = HERRAMIENTA_BARRA
				mision_text_hide = true
			}
		}
		else if herramienta = HERRAMIENTA_BARRA{
			if _brillo{
				draw_set_color(ui_boton_azul)
				draw_set_alpha(_parpadeo)
				draw_circle(room_width - 448, room_height - 52, 48, false)
				draw_set_alpha(1)
				draw_set_color(_color)
			}
			if draw_sprite_boton(spr_construir, 0, room_width - 480, room_height - 80, 64, 56){
				build_menu = 1
				menu_x = room_width / 2
				menu_y = room_height / 2
				android_building = false
			}
			if draw_sprite_boton(spr_basura, 0, room_width - 400, room_height - 80, 64, 56)
				herramienta = HERRAMIENTA_DEMOLER
			if draw_sprite_boton(spr_items, 7, room_width - 320, room_height - 80, 64, 56)
				herramienta = HERRAMIENTA_COMANDO
			if draw_sprite_boton(spr_demoler, 0, room_width - 240, room_height - 80, 64, 56)
				herramienta = HERRAMIENTA_RECONSTRUIR
			if draw_sprite_boton(spr_blueprint, 0, room_width - 160, room_height - 80, 64, 56){
				herramienta = HERRAMIENTA_PLANOS
				ds_grid_clear(blueprint_grid, false)
				array_resize(blueprint, 0)
				blueprint_mina = infinity
				blueprint_maxa = 0
				blueprint_minb = infinity
				blueprint_maxb = 0
			}
			if draw_sprite_boton(spr_cancelar, 0, room_width - 80, room_height - 80, 64, 56){
				herramienta = HERRAMIENTA_CERRADA
				mision_text_hide = false
			}
		}
		else{
			if herramienta = HERRAMIENTA_DEMOLER and array_length(demoler_marcados) > 0 and draw_sprite_boton(spr_aceptar, 0, room_width - 160, room_height - 80, 64, 56){
				for(a = array_length(demoler_marcados) - 1; a >= 0; a--)
					if demoler_marcados[a].vida > 0
						delete_edificio(demoler_marcados[a],, true)
				array_resize(demoler_marcados, 0)
			}
			if draw_sprite_boton(spr_cancelar, 0, room_width - 80, room_height - 80, 64, 56){
				herramienta = HERRAMIENTA_BARRA
				array_resize(demoler_marcados, 0)
				deselect_drones()
				array_resize(blueprint, 0)
				clicked = false
			}
		}
	}
	_size = DEVISE ? 100 : 200
	_size_sqr = DEVISE ? 100 : 200
	_size_sqrx = DEVISE ? 32 : 64
	_size_sqry = DEVISE ? TILE_WIDTH : 56
	if DEVISE and mouse_check_button_pressed(mb_right) and build_index = -1 and not edificio_bool[# mx, my] and not reparando and pausa != 1{
		mouse_clear(mb_right)
		if build_menu = 0{
			build_menu = 1
			menu_x = clamp(mouse_x, 100, room_width - 100)
			menu_y = clamp(mouse_y, 100, room_height - 100)
		}
		else if build_menu = 1
			build_menu = 0
		else
			build_menu = 1
	}
	if build_menu = 1{
		if not DEVISE and draw_sprite_boton(spr_cancelar, 0, room_width - 80, room_height - 80, 64, 56)
			build_menu = 0
		b = 2 * pi / array_length(categoria_nombre_disponible)
		draw_set_color(ui_texto)
		draw_circle(menu_x, menu_y, _size, true)
		if mision_actual >= 0 and tag_mision_construir[mision.objetivo]{
			flag = false
			draw_set_color(ui_boton_azul)
			draw_set_alpha(0.5)
			len = array_length(categoria_index_disponible)
			for(a = 0; a < len; a++){
				len_2 = array_length(categoria_edificios[categoria_index_disponible[a]])
				for(i = 0; i < len_2; i++)
					if categoria_edificios[categoria_index_disponible[a], i] = mision.target_id{
						flag = true
						draw_arco(menu_x, menu_y, _size, a * b, (a + 1) * b)
						break
					}
				if flag
					break
			}
			draw_set_color(ui_texto)
			draw_set_alpha(1)
		}
		draw_circle(menu_x, menu_y, _size / 10, false)
		len = array_length(categoria_nombre_disponible)
		for(a = 0; a < len; a++){
			angle = a * b
			draw_sprite_stretched(spr_items, categoria_index_disponible[a], menu_x - 15 + _size * cos(angle + b / 2), menu_y - 15 - _size * sin(angle + b / 2), _size_sqrx, _size_sqry)
			draw_line(menu_x, menu_y, menu_x + _size * cos(angle), menu_y - _size * sin(angle))
		}
		_rueda_dis = point_distance(mouse_x, mouse_y, menu_x, menu_y)
		if not DEVISE and _rueda_dis < _size_sqr and mouse_check_button_pressed(mb_left){
			mouse_clear(mb_left)
			toque_ui = true
			rueda_toque = true
		}
		if _rueda_dis < _size_sqr and (DEVISE or (rueda_toque and _rueda_dis > RUEDA_CENTRO)){
			a = floor((array_length(categoria_nombre_disponible) - arctan2(mouse_y - menu_y, mouse_x - menu_x) / b) mod array_length(categoria_nombre_disponible))
			draw_set_alpha(0.5)
			draw_arco(menu_x, menu_y, _size, a * b, (a + 1) * b)
			draw_set_alpha(1)
			draw_sprite_stretched(spr_items, categoria_index_disponible[a], menu_x - 15 + _size * cos((a + 0.5) * b), menu_y - 15 - _size * sin((a + 0.5) * b), _size_sqrx, _size_sqry)
			temp_text = categoria_nombre[categoria_index_disponible[a]]
			if DEVISE
				draw_text_background(mouse_x + 20, mouse_y, temp_text)
			else
				draw_text_background(menu_x + _size + 20, menu_y - _size, temp_text)
			if (DEVISE ? mouse_check_button_pressed(mb_left) : toque_soltado){
				mouse_clear(mb_left)
				toque_soltado = false
				rueda_toque = false
				build_menu = 2
				menu_array = categoria_edificios_disponible[categoria_index_disponible[a]]
			}
		}
		else if DEVISE and mouse_check_button_pressed(mb_left){
			mouse_clear(mb_left)
			build_menu = 0
		}
		if toque_soltado
			rueda_toque = false
	}
	else if build_menu = 2{
		if not DEVISE and draw_sprite_boton(spr_cancelar, 0, room_width - 80, room_height - 80, 64, 56)
			build_menu = 1
		b = 2 * pi / array_length(menu_array)
		draw_set_color(ui_texto)
		draw_circle(menu_x, menu_y, _size, true)
		if mision_actual >= 0 and tag_mision_construir[mision.objetivo]{
			a = array_get_index(menu_array, mision.target_id)
			if a != -1{
				draw_set_color(ui_boton_azul)
				draw_set_alpha(0.5)
				draw_arco(menu_x, menu_y, _size, a * b, (a + 1) * b)
				draw_set_color(ui_texto)
				draw_set_alpha(1)
			}
		}
		len = array_length(menu_array)
		for(a = 0; a < len; a++){
			angle = a * b
			_comprable = true
			index = menu_array[a]
			draw_line(menu_x, menu_y, menu_x + _size * cos(angle), menu_y - _size * sin(angle))
			if not cheat{
				_comprable = edificio_tecnologia[jugador, index] or not tecnologia
				if _comprable
					_comprable = is_comprable(edificio_precio_id[index], edificio_precio_num[index])
				if not _comprable{
					draw_set_alpha(0.5)
					draw_set_color(ui_boton_rojo)
					draw_arco(menu_x, menu_y, _size, angle, angle + b)
					draw_set_alpha(1)
					draw_set_color(ui_texto)
				}
			}
			draw_sprite_stretched(edificio_sprite[index], 0, menu_x - 15 + _size * cos(angle + b / 2), menu_y - 15 - _size * sin(angle + b / 2), _size_sqrx, _size_sqry)
		}
		draw_circle(menu_x, menu_y, 10, false)
		_rueda_dis = point_distance(mouse_x, mouse_y, menu_x, menu_y)
		if not DEVISE and _rueda_dis < _size_sqr and mouse_check_button_pressed(mb_left){
			mouse_clear(mb_left)
			toque_ui = true
			rueda_toque = true
		}
		if _rueda_dis < _size_sqr and (DEVISE or (rueda_toque and _rueda_dis > RUEDA_CENTRO)){
			a = floor((array_length(menu_array) - arctan2(mouse_y - menu_y, mouse_x - menu_x) / b) mod array_length(menu_array))
			draw_set_alpha(0.5)
			draw_arco(menu_x, menu_y, _size, a * b, (a + 1) * b)
			draw_set_alpha(1)
			draw_sprite_stretched(edificio_sprite[menu_array[a]], 0, menu_x - 15 + _size * cos((a + 0.5) * b), menu_y - 15 - _size * sin((a + 0.5) * b), _size_sqrx, _size_sqry)
			a = menu_array[a]
			temp_text = DEVISE ? $"{edificio_nombre[a]} ({L.hotkey}: {edificio_key[a]})\n" : $"{edificio_nombre[a]}\n"
			if not cheat{
				if tecnologia and not edificio_tecnologia[jugador, a]
					temp_text += $"  {texto_colorear(L.falta_tecnologia, "red")}\n"
				len = array_length(edificio_precio_id[a])
				for(c = 0; c < len; c++)
					temp_text += $"  {texto_costo(edificio_precio_id[a, c], edificio_precio_num[a, c], jugador_recursos[jugador, edificio_precio_id[a, c]])}\n"
			}
			temp_text += $"{edificio_descripcion[a]}\n"
			if DEVISE
				draw_text_background(mouse_x + 20, mouse_y, temp_text)
			else
				draw_text_background(menu_x + _size + 20, menu_y - _size, temp_text)
			if (DEVISE ? mouse_check_button_pressed(mb_left) : toque_soltado){
				mouse_clear(mb_left)
				toque_soltado = false
				rueda_toque = false
				build_menu = 0
				if tecnologia and not cheat and not edificio_tecnologia[jugador, a]{
					enciclopedia_item = a
					enciclopedia = 4
					input_layer = 1
				}
				else{
					build_index = a
					just_pressed = true
					prev_change = true
					clicked = false
					android_clic = true
				}
			}
		}
		else if DEVISE and mouse_check_button_pressed(mb_left){
			mouse_clear(mb_left)
			build_menu = 1
		}
		if toque_soltado
			rueda_toque = false
	}
#endregion
//Acceso directo
_tecla = keyboard_check_pressed(vk_anykey) ? ord(keyboard_lastchar) : -1
_atajo = string_upper(keyboard_string)
if _tecla != -1 and (cheat or (_tecla != CONTROL_LEFT and _tecla != CONTROL_RIGHT and _tecla != CONTROL_UP and _tecla != CONTROL_DOWN and _tecla != vk_space)) and win = 0 and not show_menu and not chat_input and input_layer = 0{
	for(a = 1; a < edificio_max; a++)
		if edificio_key[a] != "" and string_ends_with(_atajo, edificio_key[a]) and mision_edificios[a]{
			if tecnologia and not cheat and not edificio_tecnologia[jugador, a]{
				enciclopedia_item = a
				enciclopedia = 4
				input_layer = 1
			}
			else
				build_index = a
			keyboard_string = ""
			build_menu = 0
			just_pressed = true
			deselect_drones()
			clicked = false
			prev_change = true
		}
	keyboard_step = 30
}
if keyboard_step-- = 0 and not show_menu
	keyboard_string = ""
//Cancelar construcción o cerrar menú del selector
if DEVISE and (mouse_check_button_pressed(mb_right) or keyboard_check_pressed(vk_escape)) and (build_index >= 0 or show_menu){
	mouse_clear(mb_right)
	keyboard_clear(vk_escape)
	clear_edit()
}
if not DEVISE and build_index >= 0 and win = 0 and input_layer = 0 and draw_sprite_boton(spr_cancelar, 0, room_width - 80, room_height - 80, 64, 56){
	clear_edit()
	clicked = false
}
//CONSTRUCCIÓN
if build_index >= 0 and win = 0 and input_layer = 0
	menu_construccion(mx, my, xmouse, ymouse, just_pressed, prev_change, outside)
else if build_index = -1 and win = 0 and array_length(blueprint) > 0 and input_layer = 0
	menu_blueprint(mx, my)
//Destruir edificio
else{
	if ((mouse_check_button(mb_right) and prev_change) or mouse_check_button_pressed(mb_right)) and not outside and edificio_bool[# mx, my] and edificio.index != id_nucleo and edificio.jugador = jugador{
		delete_edificio(edificio,, true)
	}
	if herramienta = HERRAMIENTA_DEMOLER{
		for(a = array_length(demoler_marcados) - 1; a >= 0; a--){
			if demoler_marcados[a].vida <= 0
				swap_pop(demoler_marcados, a)
			else{
				_coordenadas = demoler_marcados[a].coordenadas
				for(c = array_length(_coordenadas) - 1; c >= 1; c -= 2){
					temp_complex = abtoxy(_coordenadas[c - 1], _coordenadas[c])
					draw_sprite_off(spr_rojo, 0, temp_complex[0], temp_complex[1],,,,, 0.5)
				}
			}
		}
		if not outside and input_layer = 0 and edificio_bool[# mx, my] and edificio.index != id_nucleo and edificio.jugador = jugador and toque_tap(){
			a = array_get_index(demoler_marcados, edificio)
			if a = -1
				array_push(demoler_marcados, edificio)
			else
				swap_pop(demoler_marcados, a)
		}
	}
}
//Juego
if menu = MENU_JUEGO{
	//Ciclo principal
	if (pausa = 0 and enciclopedia = 0) or online{
		frame_time = min(delta_time / 1_000_000, 0.25)
		acumulator += frame_time
		if online and not servidor{
			if timer + LAG < server_timer
				acumulator++
			if ++server_jugadores_timeout[0] = TIMEOUT_CLIENTE - 1
				server_jugador_irse()
			else if server_jugadores_timeout[0] = TIMEOUT_CLIENTE
				handle_server_break()
		}
		//Timeouts de clientes: entre ticks, igual que las demás acciones del servidor
		if online and servidor
			server_revisar_conexiones()
		entradas_simulacion()
		draw_once = true
		for(ticks = 0; (acumulator >= LOGIC_DT and ticks < 5) or ticks = 0; ticks++)
			step()
	}
	if info
		temp_text_right += $"FPS: {fps}\n"
	//Aviso de conexión inestable
	if online{
		if not servidor and server_jugadores_timeout[0] >= TIMEOUT_AVISO
			temp_text_right += $"{L.conexion_inestable}\n"
		else if servidor
			for(_slot = 1; _slot < MAX_JUGADORES; _slot++)
				if server_jugadores[_slot] != -1 and server_jugadores_timeout[_slot] >= TIMEOUT_AVISO
					temp_text_right += $"{texto_escapar(server_jugadores_nombre[_slot])}: {L.conexion_inestable}\n"
	}
	if oleadas{
		if oleadas_timer < 60 * oleadas_tiempo_primera{
			temp_time = oleadas_timer / 60
			seg = floor(oleadas_tiempo_primera - temp_time)
			temp_text_right += $"{seg > 60 ? string(floor(seg / 60)) + "m " : ""}{seg mod 60}s {L.game_first_wave}\n"
		}
		else{
			temp_time = (oleadas_timer / 60) - oleadas_tiempo_primera
			seg = floor(oleadas_tiempo - (temp_time mod oleadas_tiempo))
			temp_text_right += $"{seg > 60 ? string(floor(seg / 60)) + "m " : ""}{seg mod 60}s {L.game_next_wave}\n"
		}
	}
	#region Puntaje
		_rivales = (win = 0) ? puntaje_rivales() : array_create(0, 0)
		len = array_length(_rivales)
		if len > 0{
			c = 0
			for(a = 0; a < len; a++)
				c = max(c, puntaje[_rivales[a], PUNTAJE_TOTAL])
			temp_text_right += $"{L.puntaje}: {texto_colorear($"{floor(puntaje[jugador, PUNTAJE_TOTAL])}", puntaje[jugador, PUNTAJE_TOTAL] >= c ? "lime" : "orange")}\n"
			for(a = 0; a < len; a++)
				temp_text_right += $"{_rivales[a] = JUGADOR_IA ? L.jugador_ia : texto_escapar(server_jugadores_nombre[_rivales[a] - 2])}: {floor(puntaje[_rivales[a], PUNTAJE_TOTAL])}\n"
		}
	#endregion
	if mision_actual >= 0 and win = 0{
		if not tag_mision_sin_nombre[mision.objetivo]
			temp_text_right += $"\n\n{mision.nombre}\n{objetivos_nombre[mision.objetivo]} "
		if not tag_mision_sin_cantidad[mision.objetivo]
			temp_text_right += $"{mision.target_num} "
		_sprite = mision_sprite()
		if _sprite != -1
			temp_text_right += $"{texto_sprite(_sprite)} {tag_mision_recurso[mision.objetivo] ? recurso_nombre[mision.target_id] : edificio_nombre[mision.target_id]}"
		else if mision.objetivo = idm_sobrevivir_oleadas
			temp_text_right += L.mision_enemigos
		if not tag_mision_continuar[mision.objetivo]
			temp_text_right += $"\n{mision_counter[jugador]} / {mision.target_num}"
		if mision.tiempo > 0 and mision.tiempo_show{
			seg = floor(mision_current_tiempo / 60)
			_texto = $"{seg > 60 ? string(floor(seg / 60)) + "m " + string(seg mod 60) : seg}s"
			temp_text_right += $"\n{L.mision_tiempo}: {(mision.tiempo_victoria or mision_current_tiempo > MISION_TIEMPO_ALERTA) ? _texto : texto_colorear(_texto, "orange")}"
		}
	}
	if temp_text_right != ""{
		temp_text_right = string_trim(temp_text_right)
		draw_set_halign(fa_right)
		draw_text_background(room_width, DEVISE ? 0 : 64, temp_text_right)
		#region Desglosar el puntaje
			b = texto_preparar(temp_text_right).ancho
			c = DEVISE ? 0 : 64
			if array_length(_rivales) > 0 and not grafic_hideui and mouse_x > room_width - b and mouse_y > c and mouse_y < c + string_height(temp_text_right)
				draw_text_background(room_width - b - 80, c, texto_puntaje())
		#endregion
		draw_set_halign(fa_left)
	}
	if not grafic_hideui and draw_sprite_boton(spr_manual,, DEVISE ? room_width - 64 : room_width - 128, DEVISE ? string_height(temp_text_right) : 0, 64, 64,, hover_sprite_boton_text, {a : $"{L.game_enciclopedia} (Y)"}){
		enciclopedia = 1
		input_layer = 1
	}
	if not DEVISE and not grafic_hideui and win = 0 and pausa != 1 and draw_sprite_boton(spr_ajustes, 0, room_width - 64, 0, 64, 64){
		pausa = 1
		clear_edit()
	}
	//Input
	if win = 0 and not show_menu and not chat_input{
		if keyboard_check_pressed(vk_anykey){
			if keyboard_check_pressed(CONTROL_PAUSE){
				keyboard_clear(CONTROL_PAUSE)
				if pausa = 0
					pausa = 2
				else if pausa = 2
					pausa = 0
			}
			if string_ends_with(keyboard_string, "cheat") and not online{
				keyboard_string = ""
				cheat = not cheat
			}
			if cheat and not online and keyboard_check_pressed(CONTROL_WAVES)
				accion_local(accion_oleadas_alternar)
			if keyboard_check_pressed(CONTROL_ENCICLOPEDIA){
				if enciclopedia = 0{
					enciclopedia = 1
					input_layer = 1
				}
				else{
					enciclopedia = 0
					input_layer = 0
				}
			}
			if cheat and not online and mision_actual >= 0 and string_ends_with(keyboard_string, "uwu"){
				keyboard_string = ""
				accion_local(accion_mision)
			}
			if cheat and not online and string_ends_with(keyboard_string, "weather"){
				keyboard_string = ""
				accion_local(accion_clima)
			}
			if cheat and not online and string_ends_with(keyboard_string, "misil"){
				keyboard_string = ""
				accion_local(accion_misil)
			}
		}
		//Mostrar redes electricas
		if keyboard_check(CONTROL_REDES){
			temp_text = ""
			for(a = array_length(redes) - 1; a >= 0; a--){
				red = redes[a]
				if array_length(red.edificios) > 1{
					temp_text += $"{L.red_red} {a}:\n"
					temp_text += $"  {L.red_consumo}: {red.consumo}\n"
					temp_text += $"  {L.red_generacion}: {red.generacion}\n"
					_perdida = red.generacion - red_produccion(red)
					if _perdida > 0
						temp_text += $"  {L.red_perdida}: {round(_perdida)} ({round(100 * _perdida / red.generacion)}%)\n"
					temp_text += $"  {L.red_bateria}: {floor(red.bateria)}/{red.bateria_max}\n"
					temp_text += edificios_text(red.edificios)
					draw_set_color(make_color_hsv(255 * a / array_length(redes), 255, 255))
					for(b = array_length(red.edificios) - 1; b >= 0; b--){
						edificio = red.edificios[b]
						center_x = edificio.center_x
						center_y = edificio.center_y
						for(c = array_length(edificio.energia_link) - 1; c >= 0; c--){
							edificio_2 = edificio.energia_link[c]
							draw_arrow_off(center_x, center_y, edificio_2.center_x, edificio_2.center_y, 8)
						}
					}
				}
			}
			draw_text_background(0, 0, temp_text)
		}
		//Mostrar redes hidraulicas
		if keyboard_check(CONTROL_FLUJO){
			temp_text = ""
			for(a = array_length(flujos) - 1; a >= 0; a--){
				flujo = flujos[a]
				if array_length(flujo.edificios) > 1{
					temp_text += $"{L.flujo_flujo} {a}:\n"
					if flujo.liquido = -1
						temp_text += $"{L.flujo_sin_liquido}\n"
					else
						temp_text += $"{liquido_nombre[flujo.liquido]}\n"
					temp_text += $"  {L.flujo_generacion}: {flujo.generacion}\n"
					temp_text += $"  {L.flujo_consumo}: {flujo.consumo}\n"
					temp_text += $"  {L.flujo_almacenado}: {floor(flujo.almacen)}/{flujo.almacen_max}\n"
					temp_text += edificios_text(flujo.edificios)
					draw_set_color(make_color_hsv(255 * a / array_length(flujos), 255, 255))
					for(b = array_length(flujo.edificios) - 1; b >= 0; b--){
						edificio = flujo.edificios[b]
						center_x = edificio.center_x
						center_y = edificio.center_y
						for(c = array_length(edificio.flujo_link) - 1; c >= 0; c--){
							edificio_2 = edificio.flujo_link[c]
							draw_arrow_off(center_x, center_y, edificio_2.center_x, edificio_2.center_y, 8)
						}
					}
				}
			}
			draw_text_background(0, 0, temp_text)
		}
	}
	//Control de cámara
	if mision_actual >= 0 and mision_camara_step > 0{
		mision_camara_step--
		zoom = 1
		camx = clamp(((mision.camera_x - room_width / 2) * (60 - mision_camara_step) + mision_camera_x_start * mision_camara_step) / 60, 0, xsize * 48 * zoom - room_width)
		camy = clamp(((mision.camera_y - room_height / 2) * (60 - mision_camara_step) + mision_camera_y_start * mision_camara_step) / 60, 0, ysize * 14 * zoom - room_height)
	}
	else if not chat_input
		control_camara()
	//Victoria / Derrota
	if win > 0{
		draw_set_color(ui_fondo)
		draw_set_alpha(min(++win_step / 100, 0.5))
		draw_rectangle(0, 0, room_width, room_height, false)
		draw_set_color(ui_texto)
		if win_step > 25{
			draw_set_alpha(min((win_step - 25) / 100, 1))
			draw_set_font(font_titulo)
			draw_set_halign(fa_center)
			draw_text(room_width / 2, 100, (win mod 10) = 1 ? array_get([L.win_victoria, L.win_defensa_victoria, L.win_enemigo_victoria], campanna_partida) : array_get([L.win_derrota, L.win_defensa_derrota, L.win_enemigo_derrota], campanna_partida))
			draw_set_font(font_normal)
			if (win mod 10) = 2 and mision_actual >= 0 and mision.tiempo > 0 and mision_current_tiempo <= 0
				draw_text(room_width / 2, 160, L.mision_tiempo_agotado)
			xpos = room_width / 2
			ypos = 200
			sec = floor(timer / 60)
			//Info general
			if win < 10{
				ypos = draw_text_ypos(xpos, ypos, $"{L.win_tiempo}: {sec >= 60 ? string(floor(sec / 60)) + "m " : ""}{sec mod 60}s")
				if tecnologia
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_tecnologias}: {jugador_conteo[# jugador, CONTEO_TECNOLOGIAS]}")
				if modo_misiones
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_misiones}: {misiones_pasadas}")
				b = 0
				for(a = 0; a < rss_max; a++)
					b += recursos_obtenidos[a]
				if b > 0{
					if draw_boton(xpos, ypos + 10, $"{L.recursos_obtenidos}: {num_format(b)}", ui_azul){
						usable_rss_bool = array_create(rss_max, true)
						win += 10
					}
					ypos += text_y + 10
				}
				b = 0
				for(a = array_length(energia_producida) - 1; a >= 0; a--)
					b += energia_producida[a]
				if b > 0{
					if draw_boton(xpos, ypos + 10, $"{L.energia_producida}: {num_format(b)}", ui_azul)
						win += 20
					ypos += text_y + 10
				}
				if draw_boton(xpos, ypos + 10, L.win_militar, ui_azul)
					win += 30
				ypos += text_y + 10
				if draw_boton(xpos, ypos + 10, $"{L.puntaje}: {floor(puntaje[jugador, PUNTAJE_TOTAL])}", ui_azul)
					win += 40
				ypos += text_y + 10
			}
			//Info recursos
			else if win < 20{
				ypos = draw_text_ypos(xpos, ypos + 10, L.recursos_obtenidos)
				if draw_boton(xpos, ypos + 10, L.volver, ui_azul)
					win -= 10
				ypos += text_y + 20
				show_array = array_create(array_length(recursos_obtenidos_time))
				len = array_length(recursos_obtenidos_time)
				for(a = 0; a < len; a++){
					show_array[a] = array_create(rss_max, 0)
					for(b = 0; b < rss_max; b++)
						array_set(show_array[a], b, recursos_obtenidos_time[a, b])
				}
				for(a = 0; a < rss_max; a++)
					if recursos_obtenidos[a] > 0{
						if usable_rss_bool[a]
							draw_set_color(recurso_color[a])
						else{
							draw_set_color(make_color_hsv(color_get_hue(recurso_color[a]), color_get_saturation(recurso_color[a]), color_get_value(recurso_color[a]) / 2))
							len = array_length(recursos_obtenidos_time)
							for(b = 0; b < len; b++)
								array_set(show_array[b], a, 0)
						}
						if draw_boton(xpos, ypos, $"{recurso_nombre[a]}: {num_format(recursos_obtenidos[a])}",, draw_get_color(),, false)
							usable_rss_bool[a] = not usable_rss_bool[a]
						ypos += text_y
					}
				draw_graph(xpos - 200, ypos, 400, 100, show_array, recurso_color)
			}
			//Info energía
			else if win < 30{
				ypos = draw_text_ypos(xpos, ypos + 10, L.red_energia)
				if draw_boton(xpos, ypos + 10, L.volver, ui_azul)
					win -= 20
				ypos += text_y + 20
				for(a = array_length(energia_producida) - 1; a >= 0; a--){
					temp_prod += energia_producida[a]
					temp_cons += energia_consumida[a]
					temp_perd += energia_perdida[a]
				}
				draw_set_color(ui_color_energia)
				ypos = draw_text_ypos(xpos, ypos, $"{L.energia_producida}: {num_format(temp_prod)}")
				draw_set_color(ui_fondo)
				ypos = draw_text_ypos(xpos, ypos, $"{L.energia_consumida}: {num_format(temp_cons)}")
				if (temp_prod + temp_perd) > 0{
					draw_set_color(ui_boton_rojo)
					ypos = draw_text_ypos(xpos, ypos, $"{L.energia_perdida}: {num_format(temp_perd)} ({100 - floor(100 * temp_prod / (temp_prod + temp_perd))}%)")
				}
				draw_set_color(ui_texto)
				draw_graph(xpos - 200, ypos, 400, 100, [energia_producida, energia_consumida, energia_perdida], [ ui_color_energia, ui_fondo, ui_boton_rojo], true)
			}
			//Info militar
			else if win < 40{
				ypos = draw_text_ypos(xpos, ypos + 10, L.win_militar)
				if draw_boton(xpos, ypos + 10, L.volver, ui_azul)
					win -= 30
				ypos += text_y + 20
				b = jugador_conteo[# jugador, CONTEO_EDIFICIOS]
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_edificios}: {b}")
				b = conteo_rivales(jugador, CONTEO_EDIFICIOS_PERDIDOS)
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_edificios_destruidos}: {b}")
				b = jugador_conteo[# jugador, CONTEO_EDIFICIOS_PERDIDOS]
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_edificios_perdidos}: {b}")
				b = jugador_conteo[# jugador, CONTEO_DRONES]
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_drones}: {b}")
				b = jugador_conteo[# jugador, CONTEO_DRONES_PERDIDOS]
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_drones_perdidos}: {b}")
				b = conteo_rivales(jugador, CONTEO_DRONES_PERDIDOS)
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_enemigos}: {b}")
				b = conteo_rivales(jugador, CONTEO_DMG)
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_dmg_causado}: {num_format(b)}")
				b = jugador_conteo[# jugador, CONTEO_DMG]
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_dmg_recibido}: {num_format(b)}")
				b = jugador_conteo[# jugador, CONTEO_CURADO]
				if b > 0
					ypos = draw_text_ypos(xpos, ypos, $"{L.win_dmg_curado}: {num_format(b)}")
			}
			else if win < 50{
				ypos = draw_text_ypos(xpos, ypos + 10, L.puntaje)
				if draw_boton(xpos, ypos + 10, L.volver, ui_azul)
					win -= 40
				ypos += text_y + 20
				ypos = draw_text_ypos(xpos, ypos, texto_puntaje())
			}
			//Victoria
			if (win mod 10) = 1{
				if win_step = 26 and territorio_actual != -1{
					if campanna_partida = PARTIDA_CAMPANNA_DEFENSA
						ganar_defensa()
					else
						descubrir_zona(territorio_actual)
				}
				if draw_boton(room_width / 2, room_height - 200, L.win_seguir_jugando){
					mision_actual = -1
					win_step = 0
					win = 0
				}
			}
			//Derrota
			if (win mod 10) = 2{
				if territorio_actual != -1{
					b = territorio_actual
					c = campanna_costo_multiplicador(b)
					flag = (world_visible[b] = 2 or campanna_alcanza(world_costo_id[b], world_costo_num[b], c))
					if campanna_partida != PARTIDA_CAMPANNA_DEFENSA and draw_boton(room_width / 2, room_height - 250, (world_visible[b] = 2 or array_length(world_costo_num[b]) = 0) ? L.win_reintentar : $"{L.win_reintentar}:" + campanna_texto_recursos(world_costo_id[b], world_costo_num[b],, true, c, false), flag ? ui_azul : ui_gris) and flag{
						game_terminar(fin_salir, MENU_CAMPANNA)
						entrar_territorio(b)
					}
				}
				else if tutorial > 0 and draw_boton(room_width / 2, room_height - 250, L.win_reintentar, ui_azul){
					load_escenario_buffer($"mision_{tutorial}.txt")
					game_start()
				}
			}
			if draw_boton(room_width / 2, room_height - 150, L.win_salir, ui_rojo) or keyboard_check_pressed(vk_escape){
				keyboard_clear(vk_escape)
				game_terminar(fin_salir, territorio_actual != -1 ? MENU_CAMPANNA : MENU_PRINCIPAL)
			}
		}
		draw_set_alpha(1)
	}
}
else if not chat_input
	control_camara()
if menu = MENU_JUEGO or menu = MENU_EDITOR_JUEGO{
	if win = 0 and not show_menu and (not chat_input and keyboard_check_pressed(vk_anykey)){
		if (keyboard_check_pressed(CONTROL_MENU) or (not DEVISE and keyboard_check_pressed(vk_backspace))) and pausa != 1{
			if not DEVISE
				keyboard_clear(vk_backspace)
			pausa = 1
			clear_edit()
			mouse_clear(mb_any)
			keyboard_clear(vk_anykey)
		}
		if keyboard_check_pressed(CONTROL_HIDEUI)
			grafic_hideui = not grafic_hideui
		if keyboard_check_pressed(CONTROL_MUSIC)
			sound_change()
		if keyboard_check_pressed(CONTROL_INFO){
			info = not info
			save_setting("", "info", info)
		}
		if keyboard_check_pressed(CONTROL_FLOW){
			keyboard_clear(CONTROL_FLOW)
			flow = (flow + 1) mod flow_max
		}
	}
	if flow > 0
		draw_flow()
	#region Fundido del sonido del clima
		if sonido{
			clima_volumen = clamp(clima_volumen + (clima > 0 ? 1 : -1) / CLIMA_FUNDIDO, 0, 1)
			if clima_volumen > 0{
				if clima_sonido < 0 or not audio_is_playing(clima_sonido)
					clima_sonido = audio_play_sound(bioma = bioma_pradera ? snd_rain : snd_wind, 0, true, 0)
				audio_sound_gain(clima_sonido, clima_volumen, 0)
			}
			else if clima_sonido >= 0{
				audio_stop_sound(clima_sonido)
				clima_sonido = -1
			}
		}
	#endregion
}
update_cursor()
if sprite_boton_text != ""
	draw_text_background(mouse_x, mouse_y + 20, sprite_boton_text)
if sonido{
	for(a = 0; a < SONIDOS_MAX; a++){
		if not audio_is_paused(sonido_id[a]) and volumen[a] = 0
			audio_pause_sound(sonido_id[a])
		if audio_is_paused(sonido_id[a]) and volumen[a] > 0
			audio_resume_sound(sonido_id[a])
		audio_sound_gain(sonido_id[a], volumen[a], 0)
	}
	if clic_sound
		audio_play_sound(snd_click, 1, false, 0.3)
}
if musica and random(3600) < 1{
	flag = true
	for(a = array_length(MUSICA) - 1; a >= 0; a--)
		if audio_is_playing(MUSICA[a]){
			flag = false
			break
		}
	if flag
		audio_play_sound(MUSICA[irandom(array_length(MUSICA) - 1)], 1, false)
}
if array_length(chat) > 0{
	if get_keyboard_string != 1000{
		len = array_length(chat)
		for(pos = 0; pos < len; pos++)
			if chat_time[pos] > image_index - 600
				break
	}
	pos = max(pos, array_length(chat) - 10)
	len = array_length(chat)
	for(a = pos; a < len; a++)
		max_width = max(max_width, string_width(string(chat[a])))
	if get_keyboard_string = 1000{
		chat_input = true
		max_width = max(max_width, string_width($"'{chat_text}'"))
		if keyboard_check_pressed(vk_enter){
			keyboard_clear(vk_enter)
			chat_input = false
			get_keyboard_string = -1
			chat_mensaje(chat_text)
			if online
				server_mensaje(online_nombre, chat_text)
			chat_text = ""
		}
		if keyboard_check_pressed(vk_escape)
			chat_input = false
	}
	else
		chat_input = false
	draw_set_color(ui_fondo)
	draw_set_alpha(0.5)
	draw_rectangle(0, room_height, max_width, room_height - ui_height * (array_length(chat) - pos) - ui_height, false)
	draw_set_color(ui_texto)
	draw_set_alpha(1)
	len = array_length(chat)
	for(a = pos; a < len; a++)
		draw_text(0, room_height + ui_height * (a - array_length(chat)) - ui_height, string(chat[a]))
	draw_boton_text_counter = 1000
	chat_text = draw_boton_text(0, room_height - ui_height, chat_text, false,, false)
}
if keyboard_check(CONTROL_TAB) and online{
	draw_set_color(ui_fondo)
	draw_set_halign(fa_center)
	draw_set_alpha(0.5)
	max_width = 0
	max_height = ui_height
	for(a = 0; a < MAX_JUGADORES; a++)
		if server_jugadores[a] != -1{
			max_width = max(max_width, string_width(server_jugadores_nombre[a]))
			max_height += 2 * ui_height
		}
	max_width += 30
	draw_rectangle((room_width - max_width) / 2, 150, (room_width + max_width) / 2, 150 + max_height, false)
	draw_set_color(ui_texto)
	draw_set_alpha(1)
	ypos = 160
	for(a = 0; a < MAX_JUGADORES; a++)
		if server_jugadores[a] != -1{
			if draw_boton(room_width / 2, ypos, server_jugadores_nombre[a],,,, true) and a != 0 and servidor
				server_jugador_expulsar(a)
			ypos += text_y * 1.5
		}
	draw_set_halign(fa_left)
}
if enciclopedia > 0
	draw_enciclopedia(, 1)
draw_sprite_stretched(spr_vineta, 0, 0, 0, room_width, room_height)
if debug_frame_time{
	draw_set_halign(fa_right)
	draw_set_valign(fa_bottom)
	draw_set_color(ui_texto)
	draw_text(room_width, room_height, $"frame_time: {debug_frame_time_value}µs")
	debug_frame_time_value_2 += get_timer() - _frame_time
	if (image_index mod 60) = 0{
		debug_frame_time_value = floor((debug_frame_time_value + debug_frame_time_value_2 / 60) / 2)
		debug_frame_time_value_2 = 0
	}
}
