function control_camara(min_camx = 0){
	with control{
		var cam_vel = 8, centro_x = 0, centro_y = 0
		//WINDOWS
		if DEVISE{
			if keyboard_check(vk_lcontrol) and mouse_wheel_up() and zooming < 4
				zooming *= power(2, 0.2)
			if keyboard_check(vk_lcontrol) and mouse_wheel_down() and zooming > 0.5
				zooming *= power(2, -0.2)
			if zoom != zooming
				aplicar_zoom(clamp(zooming, zoom * power(2, -0.05), zoom * power(2, 0.05)), min_camx, mouse_x, mouse_y)
			if keyboard_check(CONTROL_RIGHT)
				camx = min(camx + cam_vel * (1 + 1.5 * keyboard_check(vk_lshift)), xsize * 48 * zoom - room_width)
			if keyboard_check(CONTROL_DOWN)
				camy = min(camy + cam_vel * (1 + 1.5 * keyboard_check(vk_lshift)), ysize * 14 * zoom - room_height)
			if camx > min_camx and keyboard_check(CONTROL_LEFT)
				camx = max(camx - cam_vel * (1 + 1.5 * keyboard_check(vk_lshift)), min_camx)
			if camy > 0 and keyboard_check(CONTROL_UP)
				camy = max(camy - cam_vel * (1 + 1.5 * keyboard_check(vk_lshift)), 0)
		}
		//ANDROID
		else if not (pausa = 1 or enciclopedia > 0 or input_layer != 0 or (show_menu and show_menu_build.index = id_procesador)){
			//ZOOM
			if (device_mouse_check_button(0, mb_left) and device_mouse_check_button(1, mb_left)){
				centro_x = (device_mouse_x(0) + device_mouse_x(1)) / 2
				centro_y = (device_mouse_y(0) + device_mouse_y(1)) / 2
				if (device_mouse_check_button(0, mb_left) and device_mouse_check_button_pressed(1, mb_left)){
					android_mouse_x = centro_x
					android_mouse_y = centro_y
					android_mouse_dis = point_distance(device_mouse_x(0), device_mouse_y(0), device_mouse_x(1), device_mouse_y(1))
					android_zoom = zoom
					android_hovering = true
					android_zooming = true
				}
				if android_hovering{
					aplicar_zoom(clamp(android_zoom + 0.01 * (point_distance(device_mouse_x(0), device_mouse_y(0), device_mouse_x(1), device_mouse_y(1)) - android_mouse_dis), 1, 4), min_camx, centro_x, centro_y, android_mouse_x, android_mouse_y)
					android_mouse_x = centro_x
					android_mouse_y = centro_y
				}
				if device_mouse_check_button(0, mb_left) and device_mouse_check_button_released(1, mb_left)
					android_hovering = false
			}
			//Movimiento
			else if not android_zooming and herramienta != HERRAMIENTA_COMANDO and not planeando{
				if mouse_check_button_pressed(mb_left){
					android_mouse_x = mouse_x
					android_mouse_y = mouse_y
					android_camx = camx
					android_camy = camy
					android_hovering = true
				}
				if mouse_check_button(mb_left) and android_hovering{
					camx = clamp(android_camx - mouse_x + android_mouse_x, min_camx, xsize * 48 * zoom - room_width)
					camy = clamp(android_camy - mouse_y + android_mouse_y, 0, ysize * 14 * zoom - room_height)
				}
				if mouse_check_button_released(mb_left)
					android_hovering = false
			}
			if android_zooming and device_mouse_check_button_released(0, mb_left)
				android_zooming = false
		}
	}
}