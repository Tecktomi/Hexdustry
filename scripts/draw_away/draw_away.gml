function draw_away(x, y, color){
	with control{
		var angle = arctan2((room_height / 2 + camy) / zoom - y, (room_width / 2 + camx) / zoom - x), cosa = cos(angle), sina = sin(angle)
		draw_set_color(color)
		draw_line(room_width / 2 - 60 * cosa, room_height / 2 - 60 * sina, room_width / 2 - 90 * cosa, room_height / 2 - 90 * sina)
	}
}
