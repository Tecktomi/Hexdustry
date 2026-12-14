function draw_nodo_tecnologia(x, y, color, index, this_input_layer = 0, hover_function = null_function, param = {}){
	with control{
		draw_set_color(color)
		draw_circle(x, y, 25, false)
		draw_set_color(ui_fondo)
		draw_circle(x, y, 25, true)
		return draw_sprite_boton(edificio_sprite[index],, x - 20, y - 20, 40, 40, this_input_layer, hover_function, param)
	}
}
