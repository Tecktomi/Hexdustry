function ajustar_pantalla(ancho, alto){
	with control{
		var aspecto = clamp(ancho / alto, PANTALLA_ASPECTO_MIN, PANTALLA_ASPECTO_MAX)
		if aspecto >= pantalla_ancho_base / pantalla_alto_base{
			room_width = round(pantalla_alto_base * aspecto)
			room_height = pantalla_alto_base
		}
		else{
			room_width = pantalla_ancho_base
			room_height = round(pantalla_ancho_base / aspecto)
		}
		camera_set_view_size(view_camera[0], room_width, room_height)
		view_wport[0] = room_width
		view_hport[0] = room_height
		surface_resize(application_surface, room_width, room_height)
		window_set_size(room_width, room_height)
		if surface_exists(light_surface)
			surface_free(light_surface)
	}
}