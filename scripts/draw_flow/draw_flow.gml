function draw_flow(){
	with control{
		var h = draw_get_halign(), v = draw_get_valign(), a = 0, b = 0, c = 0, len = 0, color = 0, temp_complex = array_create(0, 0), temp_text = ""
		var _titulo = ["", "ia_grid_real", "chunk_dron_jugador", "chunk_edificios_estatico, chunk_edificios_dinamico, chunk_edificios_draw", $"betas: {array_length(betas)}", "campo_equipo_agua", $"lagos: {array_length(lagos)}", "pared_sombra"]
		var len_2 = 0, temp_valor = 0, _zonas = array_create(0, null_beta), _zona = null_lago
		draw_set_halign(fa_left)
		draw_set_valign(fa_top)
		draw_text(0, 0, _titulo[flow])
		draw_set_halign(fa_center)
		draw_set_valign(fa_middle)
		if flow = 2 or flow = 3
			for(a = min_chunka; a < max_chunka; a++) for(b = min_chunkb; b < max_chunkb; b++){
				if flow = 2{
					temp_text = string(array_length(chunk_dron[# a, b]))
					for(c = 0; c < EQUIPOS; c++)
						temp_text += $"\n-{array_length(ds_grid_get(chunk_dron_jugador[c], a, b))}"
				}
				else
					temp_text = $"{array_length(chunk_edificios_estatico[# a, b])}\n{array_length(chunk_edificios_dinamico[# a, b])}\n{array_length(chunk_edificios_draw[# a, b])}"
				temp_complex = abtoxy(a * CHUNK_WIDTH, b * CHUNK_HEIGHT)
				draw_text_off(temp_complex[0], temp_complex[1], temp_text)
			}
		else if flow = 4 or flow = 6{
			_zonas = flow = 4 ? betas : lagos
			len = array_length(_zonas)
			for(a = 0; a < len; a++){
				_zona = _zonas[a]
				color = make_color_hsv(255 * a / len, 127, 127)
				len_2 = array_length(_zona.terrenos)
				for(b = 0; b < len_2; b += 2){
					temp_complex = abtoxy(_zona.terrenos[b], _zona.terrenos[b + 1])
					draw_sprite_off(spr_hexagono, 0, temp_complex[0], temp_complex[1],,,, color, 0.5)
				}
				draw_set_color(ui_texto)
				temp_complex = abtoxy(_zona.center_x, _zona.center_y)
				draw_text_off(temp_complex[0], temp_complex[1], $"{a}, {flow = 4 ? _zona.cantidad : array_length(_zona.terrenos) / 2}")
			}
		}
		else for(a = mina; a < maxa; a++) for(b = minb; b < maxb; b++){
			if flow = 1
				temp_valor = ia_grid_real[# a, b]
			else if flow = 5 and tag_agua[terreno[# a, b]]
				temp_valor = campo_de_equipo(JUGADOR_IA, true).dis[# a, b]
			else if flow = 7 and terreno_pared[terreno[# a, b]]
				temp_valor = pared_sombra[# a, b]
			else
				continue
			temp_complex = abtoxy(a, b)
			draw_text_off(temp_complex[0], temp_complex[1], temp_valor)
		}
		if flow = 1 and IA and array_length(ia_build_queue) > ia_build_pos and ia_build_queue[ia_build_pos, 0] >= 0{
			temp_complex = abtoxy(ia_build_queue[ia_build_pos, 2], ia_build_queue[ia_build_pos, 3])
			draw_sprite_off(edificio_sprite[ia_build_queue[ia_build_pos, 0]], 0, temp_complex[0], temp_complex[1],,,,, 0.5)
		}
		draw_set_halign(h)
		draw_set_valign(v)
	}
}
