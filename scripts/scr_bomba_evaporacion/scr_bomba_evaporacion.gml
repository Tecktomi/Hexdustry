function scr_bomba_evaporacion(edificio = control.null_edificio){
	with control{
		var index = edificio.index, flujo = edificio.flujo
		if flujo.liquido = -1 or flujo.liquido = idl_agua{
			change_flujo(energia_solar * edificio_flujo_consumo[index], edificio)
			flujo.liquido = idl_agua
		}
	}
}