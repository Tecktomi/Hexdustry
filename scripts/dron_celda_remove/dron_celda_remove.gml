function dron_celda_remove(dron = control.null_dron){
	with control{
		var temp_array_dron = celda_dron[# dron.celda_u, dron.celda_v]
		array_disorder_remove(temp_array_dron, dron, ptrd_celda)
	}
}