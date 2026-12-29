function draw_boton_text(xpos, ypos, variable, es_real = true, detect_real = false, box = false, input_layer = 0, wrap = 0){
	with control{
		var var_name = string(variable)
		var xx = 0, cursor_x = 0, pre_text = "", new_input = ""
		if wrap > 0
			var_name = text_wrap(var_name, wrap)
		if draw_boton(xpos, ypos, (es_real ? "" : "'") + var_name + (es_real ? "" : "'"),,,, box, input_layer){
			if detect_real
				es_real = (keyboard_string = string_digits_ext(keyboard_string))
			if es_real
				keyboard_string = string_digits_ext(string(variable))
			else
				keyboard_string = string(variable)
			get_keyboard_string = draw_boton_text_counter
			get_keyboard_cursor = string_length(keyboard_string) + 1
			get_keyboard_text = keyboard_string
			editor_list = false
		}
		if get_keyboard_string = draw_boton_text_counter++{
			xx = draw_get_halign() = fa_left ? 0 : (draw_get_halign() = fa_center ? text_x / 2 : text_x)
			draw_line(xpos - xx, ypos + text_y, xpos + text_x - xx, ypos + text_y)
			if detect_real
				es_real = (keyboard_string = string_digits_ext(keyboard_string))
			pre_text = string_copy(es_real ? $"{get_keyboard_text}" : $"'{get_keyboard_text}'", 1, get_keyboard_cursor)
			cursor_x = xpos + string_width(pre_text)
			draw_line(cursor_x - xx, ypos, cursor_x - xx, ypos + 16)
			if keyboard_check_pressed(vk_anykey){
				if keyboard_check_pressed(vk_left){
					if keyboard_check(vk_lcontrol){
						do get_keyboard_cursor = max(1, get_keyboard_cursor - 1)
						until (get_keyboard_cursor = 1 or string_char_at(get_keyboard_text, get_keyboard_cursor - 1) = " ")
					}
					else
						get_keyboard_cursor = max(1, get_keyboard_cursor - 1)
				}
				else if keyboard_check_pressed(vk_right){
					if keyboard_check(vk_lcontrol){
						do get_keyboard_cursor = min(string_length(get_keyboard_text) + 1, get_keyboard_cursor + 1)
						until (get_keyboard_cursor = string_length(get_keyboard_text) + 1 or string_char_at(get_keyboard_text, get_keyboard_cursor - 1) = " ")
					}
					else
						get_keyboard_cursor = min(string_length(get_keyboard_text) + 1, get_keyboard_cursor + 1)
				}
				else if keyboard_check_pressed(vk_backspace) and get_keyboard_cursor > 1{
					if keyboard_check(vk_lcontrol){
						do get_keyboard_text = string_delete(get_keyboard_text, --get_keyboard_cursor, 1)
						until (string_char_at(get_keyboard_text, get_keyboard_cursor - 1) = " " or get_keyboard_cursor = 1)
					}
					else
						get_keyboard_text = string_delete(get_keyboard_text, --get_keyboard_cursor, 1)
				}
				else if keyboard_check_pressed(vk_delete){
					if keyboard_check(vk_lcontrol){
						do get_keyboard_text = string_delete(get_keyboard_text, get_keyboard_cursor, 1)
						until (string_char_at(get_keyboard_text, get_keyboard_cursor) = " " or get_keyboard_cursor > string_length(get_keyboard_text))
					}
					else
						get_keyboard_text = string_delete(get_keyboard_text, get_keyboard_cursor, 1)
				}
				else if keyboard_check(vk_lcontrol) and keyboard_check_pressed(ord("V")){
					get_keyboard_text = string_insert(clipboard_get_text(), get_keyboard_text, get_keyboard_cursor)
					get_keyboard_cursor += string_length(clipboard_get_text())
				}
				else if keyboard_check_pressed(vk_home)
					get_keyboard_cursor = 1
				else if keyboard_check_pressed(vk_end)
					get_keyboard_cursor = string_length(get_keyboard_text) + 1
				else if keyboard_check_pressed(vk_enter)
					get_keyboard_string = -1
				else if not keyboard_check_pressed(vk_lcontrol){
					new_input = keyboard_lastchar
					if new_input != "" and ord(new_input) >= 32 and ord(new_input) < 127
						get_keyboard_text = string_insert(new_input, get_keyboard_text, get_keyboard_cursor++)
				}
				if not (keyboard_check_pressed(vk_escape) or keyboard_check_pressed(vk_lcontrol))
					keyboard_clear(keyboard_key)
			}
			keyboard_string = get_keyboard_text
			if es_real
				variable = (string_digits_ext(keyboard_string) = "" ? 0 : real(string_digits_ext(keyboard_string)))
			else
				variable = keyboard_string
			exit_keyboard_input()
		}
		return variable
	}
}