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
		var a, buffer, escenario, file
		for(a = array_length(world_visible) - 1; a >= 0; a--)
			icosaedro_color[a] = world_visible[a] = 0 ? world_color_oculto : ((world_visible[a] = 2 and world_escenario[a] != "") ? world_color_mision : world_color_terreno)
		a = draw_icosaedro(room_width / 2, room_height / 2, room_height / 2 - 140)
		if a != -1 and world_visible[a] = 2{
			ini_open("settings.ini")
			if ini_key_exists("World mision", string(world_tutorial[a])) and file_exists($"Tutorial/mision{world_tutorial[a]}.save"){
				buffer = buffer_load($"Tutorial/mision{world_tutorial[a]}.save")
				if load_game_buffer(buffer){
					game_start(, true)
					tutorial = world_tutorial[a]
					tecnologia = true
					cheat = false
				}
				buffer_delete(buffer)
			}
			else{
				escenario = world_escenario[a]
				if escenario != ""{
					file = load_escenario_buffer(escenario)
					if file != ""
						game_start()
					tutorial = world_tutorial[a]
					tecnologia = true
					cheat = false
				}
			}
			ini_close()
		}
		a = icosaedro_hover
		if a != -1 and world_visible[a] = 2 and world_escenario[a] != ""
			draw_sprite_ext(world_sprite[a], 0, room_width - 250, room_height / 2, 4, 4, 0, c_white, 1)
	}
}