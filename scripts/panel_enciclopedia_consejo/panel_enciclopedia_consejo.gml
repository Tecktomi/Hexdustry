function panel_enciclopedia_consejo(xpos = 0, ypos = 0, param = {_this_input_layer : 0}){
	with control{
		var ei = enciclopedia_item, _input_layer = param._this_input_layer, c = consejos_texto[ei], acciones = array_create(0, enciclopedia_link), t = "", a, b
		draw_set_font(font_titulo)
		ypos = draw_text_ypos(xpos + 10, ypos, consejos_nombre[ei])
		draw_set_font(font_normal)
		xpos += 20
		//Control de Cámara
		if ei = 0
			t = $"{c[0]}\n{c[1]}\n\n{c[2]}\n{c[3]}\n{c[4]}\n{c[5]}"
		//Construcción
		else if ei = 1{
			var len_c = array_length(c)
			for(a = 0; a < len_c; a++)
				t += (a > 0 ? "\n" : "") + c[a]
			t += " " + texto_item(4, id_tunel, acciones)
		}
		//Redes eléctricas
		else if ei = 2{
			t = $"{c[0]}\n{c[1]}"
			for(a = 0; a < edificio_max; a++)
				if edificio_energia[a] and edificio_energia_consumo[a] < 0
					t += "\n- " + texto_item(4, a, acciones)
			t += $"\n{c[2]}\n- "
			t += texto_item(4, id_cable, acciones)
			t += "\n- " + texto_item(4, id_torre_de_alta_tension, acciones)
			t += $"\n{c[5]}"
			t += $"\n{c[3]}\n- "
			t += texto_item(4, id_bateria, acciones)
			t += $"\n{c[4]}"
			for(a = 0; a < edificio_max; a++)
				if edificio_energia[a] and edificio_energia_consumo[a] > 0
					t += "\n- " + texto_item(4, a, acciones)
		}
		//Redes de líquidos
		else if ei = 3{
			t = $"{c[0]}\n{c[1]} "
			t += texto_item(4, id_bomba_hidraulica, acciones)
			t += $"\n{c[2]} "
			t += texto_item(4, id_tuberia, acciones)
			t += $"\n{c[3]} "
			t += texto_item(4, id_deposito, acciones)
			t += $"\n{c[4]}"
			for(a = 0; a < liquido_max; a++){
				t += $"\n\n{c[5]} {texto_liquido(a)}"
				for(b = 0; b < edificio_max; b++)
					if array_contains(edificio_flujo_liquido[b], a)
						t += "\n- " + texto_item(4, b, acciones)
			}
		}
		//Procesadores
		else if ei = 4{
			t = texto_item(4, id_procesador, acciones)
			t += $" {c[0]}\n {c[1]}\n"
			t += texto_item(4, id_mensaje, acciones)
			t += $" {c[3]} "
			t += texto_item(4, id_procesador, acciones)
			t += "\n"
			t += texto_item(4, id_memoria, acciones)
			t += $" {c[4]}\n"
			t += texto_item(4, id_pantalla, acciones)
			t += $" {c[5]}\n\n{c[2]}"
			var len_procesador_instrucciones_nombre = array_length(procesador_instrucciones_nombre)
			for(a = 0; a < len_procesador_instrucciones_nombre; a++)
				t += $"\n- {texto_colorear(procesador_instrucciones_nombre[a], "ui_color_procesador")}: {procesador_instrucciones_descripcion[a]}"
		}
		//Uranio
		else if ei = 5{
			t = c[0] + (c[0] = "" ? "" : " ")
			t += texto_item(3, idr_uranio_bruto, acciones)
			t += $" {c[1]} "
			t += texto_item(4, id_taladro_de_explosion, acciones)
			t += $"\n{c[2]}"
			for(a = 0; a < edificio_max; a++)
				if array_contains(edificio_precio_id[a], idr_uranio_bruto)
					t += "\n- " + texto_item(4, a, acciones)
			t += $"\n{c[3]}"
			for(a = 0; a < edificio_max; a++)
				if array_contains(edificio_input_id[a], idr_uranio_bruto)
					t += "\n- " + texto_item(4, a, acciones)
			t += $"\n{c[4]} "
			t += texto_item(4, id_refineria_de_metales, acciones)
			t += $" {c[5]} "
			t += texto_item(3, idr_uranio_empobrecido, acciones)
			t += $" {c[6]} "
			t += texto_item(3, idr_uranio_enriquecido, acciones)
			t += $".\n{c[7]} {recurso_nombre[idr_uranio_bruto]}\n{c[8]} {recurso_nombre[idr_uranio_enriquecido]} {c[9]}\n- {c[10]} "
			t += texto_item(4, id_planta_nuclear, acciones)
			t += $"\n- {c[11]} "
			t += texto_item(4, id_silo_de_misiles, acciones)
			t += $"\n- {c[12]} "
			t += texto_item(4, id_planta_de_enriquecimiento, acciones)
		}
		else
			t = c[0]
		ypos = draw_texto(xpos, ypos, room_width - xpos - 120, t, _input_layer, acciones)
		return [xpos + text_x, ypos]
	}
}
