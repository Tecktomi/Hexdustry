function draw_resaltar(x1, y1, x2, y2){
	with control{
		var a = 0
		draw_set_alpha(abs(sin(image_index / 20)))
		draw_set_color(ui_color_lava)
		for(a = 2; a <= 6; a += 2)
			draw_roundrect(x1 - a, y1 - a, x2 + a, y2 + a, true)
		draw_set_alpha(1)
	}
}
