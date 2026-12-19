function draw_flow(){
	with control{
		var h = draw_get_halign(), v = draw_get_valign(), a, b, c, temp_complex, aa, bb, temp_array_1
		var temp_array_2, temp_array_3, len, len_2, color, temp_beta, temp_lago, temp_text
		if flow = 1{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, "ia_grid_real")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			for(a = mina; a < maxa; a++) for(b = minb; b < maxb; b++){
				temp_complex = abtoxy(a, b)
				draw_text_off(temp_complex[0], temp_complex[1], ia_grid_real[# a, b])
			}
		}
		else if flow = 2{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, "chunk_dron_jugador")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			for(a = min_chunka; a < max_chunka; a++) for(b = min_chunkb; b < max_chunkb; b++){
				temp_text = array_length(chunk_dron[# a, b])
				temp_complex = abtoxy(a * CHUNK_WIDTH, b * CHUNK_HEIGHT)
				for(c = 0; c < EQUIPOS; c++)
					temp_text += $"\n-{array_length(ds_grid_get(chunk_dron_jugador[c], a, b))}"
				draw_text_off(temp_complex[0], temp_complex[1], temp_text)
			}
		}
		else if flow = 3{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, "chunk_edificios_estatico, chunk_edificios_dinamico, chunk_edificios_draw")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			for(a = min_chunka; a < max_chunka; a++) for(b = min_chunkb; b < max_chunkb; b++){
				temp_complex = abtoxy(a * CHUNK_WIDTH, b * CHUNK_HEIGHT)
				temp_array_1 = chunk_edificios_estatico[# a, b]
				temp_array_2 = chunk_edificios_dinamico[# a, b]
				temp_array_3 = chunk_edificios_draw[# a, b]
				draw_text_off(temp_complex[0], temp_complex[1], $"{array_length(temp_array_1)}\n{array_length(temp_array_2)}\n{array_length(temp_array_3)}")
			}
		}
		else if flow = 4{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, $"betas: {array_length(betas)}")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			len = array_length(betas)
			for(a = 0; a < len; a++){
				temp_beta = betas[a]
				len_2 = array_length(temp_beta.terrenos)
				color = make_color_hsv(255 * a / len, 127, 127)
				for(b = 0; b < len_2;){
					aa = temp_beta.terrenos[b++]
					bb = temp_beta.terrenos[b++]
					temp_complex = abtoxy(aa, bb)
					draw_sprite_off(spr_hexagono, 0, temp_complex[0], temp_complex[1],,,, color, 0.5)
				}
				draw_set_color(ui_texto)
				temp_complex = abtoxy(temp_beta.center_x, temp_beta.center_y)
				draw_text_off(temp_complex[0], temp_complex[1], $"{a}, {temp_beta.cantidad}")
			}
		}
		else if flow = 5{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, "campo_equipo_agua")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			for(a = mina; a < maxa; a++) for(b = minb; b < maxb; b++) if tag_agua[terreno[# a, b]]{
				temp_complex = abtoxy(a, b)
				draw_text_off(temp_complex[0], temp_complex[1], campo_de_equipo(JUGADOR_IA, true).dis[# a, b])
			}
		}
		else if flow = 6{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, $"lagos: {array_length(lagos)}")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			len = array_length(lagos)
			for(a = 0; a < len; a++){
				temp_lago = lagos[a]
				len_2 = array_length(temp_lago.terrenos)
				color = make_color_hsv(255 * a / len, 127, 127)
				for(b = 0; b < len_2;){
					aa = temp_lago.terrenos[b++]
					bb = temp_lago.terrenos[b++]
					temp_complex = abtoxy(aa, bb)
					draw_sprite_off(spr_hexagono, 0, temp_complex[0], temp_complex[1],,,, color, 0.5)
				}
				draw_set_color(ui_texto)
				temp_complex = abtoxy(temp_lago.center_x, temp_lago.center_y)
				draw_text_off(temp_complex[0], temp_complex[1], $"{a}, {len_2 / 2}")
			}
		}
		else if flow = 7{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, "ia_grid_real")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			for(a = mina; a < maxa; a++) for(b = minb; b < maxb; b++){
				temp_complex = abtoxy(a, b)
				draw_text_off(temp_complex[0], temp_complex[1], ia_grid_real[# a, b])
			}
			if IA and array_length(ia_build_queue) > ia_build_pos and ia_build_queue[ia_build_pos, 0] >= 0{
				temp_complex = ia_build_queue[ia_build_pos]
				var temp_complex_2 = abtoxy(temp_complex[2], temp_complex[3])
				draw_sprite_off(edificio_sprite[temp_complex[0]], 0, temp_complex_2[0], temp_complex_2[1],,,,, 0.5)
			}
		}
		else if flow = 8{
			draw_set_halign(fa_left)
			draw_set_valign(fa_top)
			draw_text(0, 0, "pared_sombra")
			draw_set_halign(fa_center)
			draw_set_valign(fa_middle)
			for(a = mina; a < maxa; a++) for(b = minb; b < maxb; b++) if terreno_pared[terreno[# a, b]]{
				temp_complex = abtoxy(a, b)
				draw_text_off(temp_complex[0], temp_complex[1], pared_sombra[# a, b])
			}
		}
		draw_set_halign(h)
		draw_set_valign(v)
	}
}