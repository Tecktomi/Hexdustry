function draw_icosaedro(_x, _y, _radio, _input_layer = 0){
	with control{
		var i = 0, j = 0, n = array_create(0, 0), v = array_create(0, 0), z1 = 0, z2 = 0, cara = array_create(0, 0), total = 0, color = 0, cx = 0, cy = 0, dentro = false, p = 0, q = 0, tex = 0, ancho = 0, ru = 0, rv = 0, uc = 0, resultado = -1
		var cos_x = 0, sin_x = 0, cos_y = 0, sin_y = 0
		if _input_layer = input_layer and mouse_check_button_pressed(mb_left) and point_distance(mouse_x, mouse_y, _x, _y) < _radio{
			icosaedro_arrastre = true
			icosaedro_arrastre_dist = 0
			icosaedro_objetivo = -1
			icosaedro_mouse_x = mouse_x
			icosaedro_mouse_y = mouse_y
		}
		if icosaedro_arrastre{
			icosaedro_arrastre_dist += point_distance(icosaedro_mouse_x, icosaedro_mouse_y, mouse_x, mouse_y)
			icosaedro_roty += radtodeg((mouse_x - icosaedro_mouse_x) / _radio)
			icosaedro_rotx = clamp(icosaedro_rotx + radtodeg((mouse_y - icosaedro_mouse_y) / _radio), -90, 90)
		}
		icosaedro_mouse_x = mouse_x
		icosaedro_mouse_y = mouse_y
		if icosaedro_objetivo != -1{
			n = icosaedro_normal[icosaedro_objetivo]
			icosaedro_roty += angle_difference(darctan2(-n[0], n[2]), icosaedro_roty) * 0.15
			icosaedro_rotx += (darctan2(n[1], point_distance(0, 0, n[0], n[2])) - icosaedro_rotx) * 0.15
		}
		cos_x = dcos(icosaedro_rotx)
		sin_x = dsin(icosaedro_rotx)
		cos_y = dcos(icosaedro_roty)
		sin_y = dsin(icosaedro_roty)
		for(i = array_length(icosaedro_vertice) - 1; i >= 0; i--){
			v = icosaedro_vertice[i]
			z1 = v[2] * cos_y - v[0] * sin_y
			icosaedro_pantalla_x[i] = _x + _radio * (v[0] * cos_y + v[2] * sin_y)
			icosaedro_pantalla_y[i] = _y - _radio * (v[1] * cos_x - z1 * sin_x)
		}
		icosaedro_hover = -1
		draw_primitive_begin(pr_trianglelist)
		for(i = array_length(icosaedro_cara) - 1; i >= 0; i--){
			n = icosaedro_normal[i]
			z2 = n[1] * sin_x + (n[2] * cos_y - n[0] * sin_y) * cos_x
			icosaedro_z[i] = z2
			if z2 <= 0
				continue
			cara = icosaedro_cara[i]
			total = array_length(cara)
			cx = 0
			cy = 0
			dentro = (_input_layer = input_layer)
			for(j = 0; j < total; j++){
				p = cara[j]
				q = cara[(j + 1) mod total]
				cx += icosaedro_pantalla_x[p] / total
				cy += icosaedro_pantalla_y[p] / total
				if (icosaedro_pantalla_x[q] - icosaedro_pantalla_x[p]) * (mouse_y - icosaedro_pantalla_y[p]) > (icosaedro_pantalla_y[q] - icosaedro_pantalla_y[p]) * (mouse_x - icosaedro_pantalla_x[p])
					dentro = false
			}
			icosaedro_cx[i] = cx
			icosaedro_cy[i] = cy
			if dentro
				icosaedro_hover = i
			color = merge_color(c_black, dentro ? merge_color(icosaedro_color[i], c_white, 0.3) : icosaedro_color[i], 0.35 + 0.65 * z2)
			for(j = 1; j < total - 1; j++){
				draw_vertex_color(cx + 0.92 * (icosaedro_pantalla_x[cara[0]] - cx), cy + 0.92 * (icosaedro_pantalla_y[cara[0]] - cy), color, 1)
				draw_vertex_color(cx + 0.92 * (icosaedro_pantalla_x[cara[j]] - cx), cy + 0.92 * (icosaedro_pantalla_y[cara[j]] - cy), color, 1)
				draw_vertex_color(cx + 0.92 * (icosaedro_pantalla_x[cara[j + 1]] - cx), cy + 0.92 * (icosaedro_pantalla_y[cara[j + 1]] - cy), color, 1)
			}
		}
		draw_primitive_end()
		ancho = sprite_get_width(icosaedro_atlas_sprites[0]) + 2
		if not surface_exists(icosaedro_atlas){
			icosaedro_atlas = surface_create(ancho * array_length(icosaedro_atlas_sprites), sprite_get_height(icosaedro_atlas_sprites[0]))
			surface_set_target(icosaedro_atlas)
			draw_clear_alpha(c_black, 0)
			for(i = array_length(icosaedro_atlas_sprites) - 1; i >= 0; i--)
				draw_sprite(icosaedro_atlas_sprites[i], 0, ancho * i + 1 + sprite_get_xoffset(icosaedro_atlas_sprites[i]), sprite_get_yoffset(icosaedro_atlas_sprites[i]))
			surface_reset_target()
		}
		tex = surface_get_texture(icosaedro_atlas)
		ru = texture_get_width(tex) * (ancho - 2) / (2 * surface_get_width(icosaedro_atlas))
		rv = texture_get_height(tex) / 2
		draw_primitive_begin_texture(pr_trianglelist, tex)
		for(i = array_length(icosaedro_cara) - 1; i >= 0; i--){
			if icosaedro_z[i] <= 0 or icosaedro_textura[i] = -1
				continue
			cara = icosaedro_cara[i]
			total = array_length(cara)
			cx = icosaedro_cx[i]
			cy = icosaedro_cy[i]
			uc = texture_get_width(tex) * (ancho * icosaedro_textura[i] + 1) / surface_get_width(icosaedro_atlas) + ru
			color = merge_color(c_black, c_white, 0.35 + 0.65 * icosaedro_z[i])
			for(j = 1; j < total - 1; j++){
				draw_vertex_texture_color(cx + 0.78 * (icosaedro_pantalla_x[cara[0]] - cx), cy + 0.78 * (icosaedro_pantalla_y[cara[0]] - cy), uc + ru * icosaedro_uv_x[i][0], rv + rv * icosaedro_uv_y[i][0], color, 1)
				draw_vertex_texture_color(cx + 0.78 * (icosaedro_pantalla_x[cara[j]] - cx), cy + 0.78 * (icosaedro_pantalla_y[cara[j]] - cy), uc + ru * icosaedro_uv_x[i][j], rv + rv * icosaedro_uv_y[i][j], color, 1)
				draw_vertex_texture_color(cx + 0.78 * (icosaedro_pantalla_x[cara[j + 1]] - cx), cy + 0.78 * (icosaedro_pantalla_y[cara[j + 1]] - cy), uc + ru * icosaedro_uv_x[i][j + 1], rv + rv * icosaedro_uv_y[i][j + 1], color, 1)
			}
		}
		draw_primitive_end()
		if icosaedro_arrastre and not mouse_check_button(mb_left){
			icosaedro_arrastre = false
			if icosaedro_arrastre_dist < 5 and icosaedro_hover != -1{
				icosaedro_objetivo = icosaedro_hover
				resultado = icosaedro_hover
			}
		}
		return resultado
	}
}