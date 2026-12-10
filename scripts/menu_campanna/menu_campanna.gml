function menu_campanna(){
	with control{
		dibujar_fondo()
		draw_set_alpha(0.5)
		draw_set_color(c_black)
		draw_rectangle(0, 0, room_width, room_height, false)
		draw_set_alpha(1)
		draw_set_color(c_ltgray)
		draw_roundrect(100, 100, room_width - 100, room_height - 100, false)
		if draw_boton_volver(110, 110, L.volver)
			menu = MENU_PRINCIPAL
		var a, b, buffer, file
		for(a = array_length(world_visible) - 1; a >= 0; a--){
			icosaedro_color[a] = world_visible[a] = 0 ? world_color_oculto : (world_visible[a] = 2 ? world_color_capturado : (world_nivel_territorio[a] <= world_nivel ? world_color_disponible : world_color_bloqueado))
			icosaedro_textura[a] = world_visible[a] = 0 ? -1 : world_bioma[a]
		}
		a = draw_icosaedro(room_width / 2, room_height / 2, room_height / 2 - 140)
		if a != -1 and (world_visible[a] = 2 or (world_visible[a] = 1 and world_nivel_territorio[a] <= world_nivel)){
			territorio_actual = a
			if world_visible[a] = 2 and file_exists($"Tutorial/territorio{a}.save"){
				buffer = buffer_load($"Tutorial/territorio{a}.save")
				if load_game_buffer(buffer){
					game_start(, true)
					if world_tutorial[a] > 0{
						tutorial = world_tutorial[a]
						tecnologia = true
						cheat = false
					}
				}
				buffer_delete(buffer)
			}
			else if world_escenario[a] != ""{
				file = load_escenario_buffer(world_escenario[a])
				if file != ""
					game_start()
				tutorial = world_tutorial[a]
				tecnologia = true
				cheat = false
			}
			else{
				if xsize != world_xsize or ysize != world_ysize{
					xsize = world_xsize
					ysize = world_ysize
					set_grid_size()
				}
				biome_seed = world_bioma[a]
				seed = world_semilla[a]
				while not generar_mapa(seed, bioma_receta[biome_seed]){}
				bioma = biome_seed
				if seed != world_semilla[a]{
					world_semilla[a] = seed
					ini_open("settings.ini")
					ini_write_real("World semilla", string(a), seed)
					ini_close()
				}
				randomize()
				mapa = -1
				game_mode = GAMEMODE_OLEADAS
				dificultad = (world_nivel_territorio[a] - 1) div 2
				aplicar_dificultad()
				game_start()
			}
		}
		a = icosaedro_hover
		if a != -1 and world_visible[a] > 0{
			draw_sprite_ext(world_bioma_sprite[world_bioma[a]], 0, room_width - 250, room_height / 2, 4, 4, 0, c_white, 1)
			b = (world_nivel_territorio[a] - 1) div 2
			draw_set_halign(fa_center)
			draw_set_color(c_black)
			draw_text(room_width - 250, room_height / 2 + 80, world_tutorial[a] > 0 ? $"{L.menu_tutorial} {world_tutorial[a]}" : $"{L.dificultad}: {b = 0 ? L.facil : (b = 1 ? L.medio : L.dificil)}")
			draw_set_halign(fa_left)
		}
	}
}