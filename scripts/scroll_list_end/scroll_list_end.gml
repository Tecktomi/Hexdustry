function scroll_list_end(){
	with control{
		var max_width = 0, size = 0, a = 0, len = 0, color = 0, item_height = 0
		if not editor_list
			exit
		if get_keyboard_string >= 0{
			size = array_length(editor_array_name)
			if array_length(editor_array) = 0{
				editor_array = array_create(size)
				for(a = 0; a < size; a++)
					editor_array[a] = a
			}
			len = min(editor_max_height, size)
			for(a = 0; a < len; a++)
				max_width = max(max_width, string_width(editor_array_name[deslizante[get_keyboard_string] + a]))
			color = draw_get_color()
			item_height = editor_item_size
			draw_set_color(ui_fondo)
			draw_rectangle(editor_xpos, editor_ypos + item_height, editor_xpos + max_width + item_height, editor_ypos + item_height * (min(editor_max_height, size) + 1), false)
			draw_set_color(ui_borde)
			draw_rectangle(editor_xpos, editor_ypos + item_height, editor_xpos + max_width + item_height, editor_ypos + item_height * (min(editor_max_height, size) + 1), true)
			draw_set_color(color)
			editor_ypos += item_height
			scroll(editor_xpos + 10, editor_ypos, size, editor_max_height, item_height, scroll_draw_boton_text_list_end, {xpos : editor_xpos + item_height, ypos : editor_ypos}, get_keyboard_string)
		}
	}
}