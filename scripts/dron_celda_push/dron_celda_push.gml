function dron_celda_push(dron = control.null_dron){
	with control{
		var temp_array_dron = array_create(0, null_dron)
		dron.celda_u = clamp(dron.a, 0, xsize - 1)
		dron.celda_v = clamp(dron.b, 0, ysize - 1) div 2
		temp_array_dron = celda_dron[# dron.celda_u, dron.celda_v]
		array_disorder_push(temp_array_dron, dron, ptrd_celda)
	}
}