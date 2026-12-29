function texto_dibujar(m, x, y){
	var cmds = m.cmds, n = array_length(cmds), alpha = draw_get_alpha(), color = draw_get_color(), halign = draw_get_halign(), valign = draw_get_valign(), i = 0, c = 0
	draw_set_halign(fa_left)
	draw_set_valign(fa_top)
	for(i = 0; i < n; i += 5){
		c = cmds[i + 4]
		draw_set_color(c = -1 ? color : c)
		if cmds[i] = 0
			draw_text(x + cmds[i + 1], y + cmds[i + 2], cmds[i + 3])
		else
			draw_sprite_ext(cmds[i + 3], 0, x + cmds[i + 1], y + cmds[i + 2], cmds[i], cmds[i], 0, c_white, alpha)
	}
	draw_set_color(color)
	draw_set_halign(halign)
	draw_set_valign(valign)
}
