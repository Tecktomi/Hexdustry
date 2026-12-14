function flujo_puntero(flujo = control.null_flujo, edificio = control.null_edificio){
	return (edificio.flujo = flujo) ? ptre_flujo_1 : ptre_flujo_2
}