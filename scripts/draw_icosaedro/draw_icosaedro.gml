function draw_icosaedro(_x, _y, _radio, _input_layer = 0){
	with control{
		var i, j, n, v, z1, z2, cara, total, color, cx, cy, dentro, p, q, resultado = -1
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
		var cos_x = dcos(icosaedro_rotx), sin_x = dsin(icosaedro_rotx), cos_y = dcos(icosaedro_roty), sin_y = dsin(icosaedro_roty)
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