function draw_toggle_setting(x, y, nombre){
	with control{
		var valor = variable_instance_get(id, nombre)
		if draw_toggle(x, y, valor) != valor{
			valor = not valor
			variable_instance_set(id, nombre, valor)
			save_setting("", nombre, valor)
		}
	}
}