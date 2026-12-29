function menu_first_time(){
	with control{
		var ypos = 200, a = 0, text_array = array_create(0, "")
		dibujar_fondo()
		text_array = ["English", "Español", "Русский"]
		draw_set_halign(fa_center)
		draw_set_font(font_titulo)
		for(a = 0; a < IDIOMAS; a++){
			if draw_boton(room_width / 2, ypos, text_array[a], ui_verde){
				FIRST_TIME = false
				idioma = a
				save_setting("", "Idioma", idioma, true)
				set_idioma()
				entrar_territorio(array_get_index(world_tutorial, 1))
			}
			ypos += text_y * 1.2
		}
		draw_text(room_width / 2, 40, L.menu_hexdustry)
		draw_set_halign(fa_left)
		draw_set_font(font_normal)
	}
}