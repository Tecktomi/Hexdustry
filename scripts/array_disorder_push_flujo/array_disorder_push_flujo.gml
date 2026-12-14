function array_disorder_push_flujo(flujo = control.null_flujo, edificio = control.null_edificio){
	edificio.punteros[flujo_puntero(flujo, edificio)] = array_length(flujo.edificios)
	array_push(flujo.edificios, edificio)
}