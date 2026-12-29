function array_disorder_remove_flujo(flujo = control.null_flujo, edificio = control.null_edificio){
	var array = flujo.edificios, len = array_length(array)
	var pointer = flujo_puntero(flujo, edificio), point = edificio.punteros[pointer]
	var temp_struct = control.null_edificio
	if array[point] != edificio
		show_error($"ERROR - array_disorder_remove_flujo\n{string_struct(edificio, 1)} no está en este flujo", true)
	temp_struct = array[len - 1]
	temp_struct.punteros[flujo_puntero(flujo, temp_struct)] = point
	swap_pop(array, point)
}