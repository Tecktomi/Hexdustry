function draw_boton(x, y, texto, back_color = ui_gris, text_color = ui_texto, boton = mb_left, box = true, _input_layer = 0, round_box = true, width = 0){
	with control{
		if texto = ""
			return false
		var color = draw_get_color(), height = string_height(texto)
		if width = 0
			width = string_width(texto)
		else
			width = max(width, string_width(texto))
		var xx = draw_get_halign() = fa_left ? 0 : (draw_get_halign() = fa_center ? width / 2 : width)
		var yy = draw_get_valign() = fa_top ? 0 : (draw_get_valign() = fa_middle ? height / 2 : height)
		var offset = 8 + 24 * not DEVISE
		var hover = (_input_layer = input_layer and mouse_x > x - xx and mouse_y > y - yy and ((box and mouse_x < x + width + offset - xx and mouse_y < y + height + offset - yy) or (not box and mouse_x < x + width - xx and mouse_y < y + height - yy)))
		if box{
			draw_set_color(hover ? ui_boton_color_hover[back_color] : ui_boton_color[back_color])
			if round_box{
				draw_roundrect(x - xx, y - yy, x + width + offset - xx, y + height + offset - yy, false)
				draw_set_color(ui_sombra)
				draw_roundrect(x - xx, y - yy, x + width + offset - xx, y + height + offset - yy, true)
			}
			else{
				draw_rectangle(x - xx, y - yy, x + width + offset - xx, y + height + offset - yy, false)
				draw_set_color(ui_sombra)
				draw_rectangle(x - xx, y - yy, x + width + offset - xx, y + height + offset - yy, true)
			}
		}
		draw_set_color(text_color)
		var text_xtext = string_delete(texto, 0, string_last_pos("\n", texto))
		var text_ytext = string_delete(texto, string_last_pos("\n", texto), string_length(texto))
		if box{
			draw_text(x + offset / 2, y + offset / 2, texto)
			text_x = width + offset
			text_y = height + offset
			text_xpos = string_width(text_xtext) + offset
			text_ypos = string_height(text_ytext) + offset
		}
		else{
			draw_text(x, y, texto)
			text_x = width
			text_y = height
			text_xpos = string_width(text_xtext)
			text_ypos = string_height(text_ytext)
		}
		draw_set_color(color)
		if hover{
			cursor = cr_handpoint
			if not box
				draw_line(x - xx, y + height - 4, x - xx + width, y + height - 4)
			if DEVISE{
				if mouse_check_button_pressed(boton){
					mouse_clear(boton)
					return true
				}
			}
			else if toque_click(x - xx, y - yy, x + width + offset * box - xx, y + height + offset * box - yy)
				return true
		}
		return false
	}
}