function aplicar_zoom(_zoom, min_camx, x, y, _x = x, _y = y){
	with control{
		var k = _zoom / zoom
		zoom = _zoom
		camx = clamp((camx + _x) * k - x, min_camx, xsize * 48 * zoom - room_width)
		camy = clamp((camy + _y) * k - y, 0, ysize * 14 * zoom - room_height)
	}
}
