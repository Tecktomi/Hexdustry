if not BROWSER and browser_width > 0 and browser_height > 0 and (browser_width != pantalla_browser_ancho or browser_height != pantalla_browser_alto){
	pantalla_browser_ancho = browser_width
	pantalla_browser_alto = browser_height
	ajustar_pantalla(browser_width, browser_height)
}
if not DEVISE{
	toque_presionado = mouse_check_button_pressed(mb_left)
	toque_soltado = mouse_check_button_released(mb_left)
	if toque_presionado{
		toque_x = mouse_x
		toque_y = mouse_y
		toque_activo = true
		toque_movido = false
		toque_ui = false
		toque_min_x = mouse_x
		toque_min_y = mouse_y
		toque_max_x = mouse_x
		toque_max_y = mouse_y
	}
	if toque_activo{
		toque_min_x = min(toque_min_x, mouse_x)
		toque_min_y = min(toque_min_y, mouse_y)
		toque_max_x = max(toque_max_x, mouse_x)
		toque_max_y = max(toque_max_y, mouse_y)
		if point_distance(toque_x, toque_y, mouse_x, mouse_y) > TOQUE_UMBRAL
			toque_movido = true
	}
	if toque_soltado
		toque_activo = false
}
reparando = keyboard_check(CONTROL_REPARAR) or herramienta = HERRAMIENTA_RECONSTRUIR
planeando = keyboard_check(CONTROL_BLUEPRINT) or (herramienta = HERRAMIENTA_PLANOS and array_length(blueprint) = 0)