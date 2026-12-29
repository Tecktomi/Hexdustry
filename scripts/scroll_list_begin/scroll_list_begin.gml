function scroll_list_begin(xpos, ypos, variable = 0, array_name = array_create(0, ""), array = array_create(0, 0), max_height = -1, _input_layer = input_layer){
	with control{
		var a = 0, b = 0, max_width = 0, size = 0, des_index = 0, i = 0, color = 0, item_height = 0, len = 0, out = 0
		if max_height < 0
			max_height = lista_filas
		variable = clamp(variable, 0, array_length(array_name) - 1)
		if draw_boton(xpos, ypos, array_name[variable],,,, false, _input_layer){
			get_keyboard_string = draw_boton_text_counter
			input_layer = 1
			deslizante[draw_boton_text_counter] = 0
		}
		a = text_x
		b = text_y
		if get_keyboard_string = draw_boton_text_counter++{
			size = array_length(array_name)
			des_index = draw_boton_text_counter - 1
			if array_length(array) = 0{
				array = array_create(size)
				for(i = 0; i < size; i++)
					array[i] = i
			}
			color = draw_get_color()
			item_height = editor_item_size
			len = min(max_height, size)
			for(i = 0; i < len; i++)
				max_width = max(max_width, string_width(array_name[deslizante[des_index] + i]))
			xpos = clamp(xpos, 0, room_width - max_width - item_height)
			ypos = clamp(ypos, 0, room_height - item_height * (min(max_height, size) + 1))
			editor_xpos = xpos
			editor_ypos = ypos
			editor_array = array
			editor_array_name = array_name
			editor_max_height = max_height
			editor_list = true
			draw_set_color(ui_fondo)
			draw_rectangle(xpos, ypos + item_height, xpos + max_width + item_height, ypos + item_height * (min(max_height, size) + 1), false)
			draw_set_color(ui_borde)
			draw_rectangle(xpos, ypos + item_height, xpos + max_width + item_height, ypos + item_height * (min(max_height, size) + 1), true)
			draw_set_color(color)
			ypos += item_height
			out = scroll(xpos + 10, ypos, size, max_height, item_height, scroll_draw_boton_text_list, {xpos : xpos + item_height, ypos : ypos, array : array, array_name : array_name, a : a, color : color}, des_index, _input_layer)
			text_x = real(a)
			text_y = real(b)
			exit_keyboard_input()
			if is_undefined(out)
				return variable
			else if out != -1
				return out
		}
		text_x = real(a)
		text_y = real(b)
		return variable
	}
}