function change_flujo(cantidad, edificio = control.null_edificio, flujo = control.null_flujo){
	with control{
		var consumo = 0, maximo = 0, index = 0, a = 0
		if flujo = null_flujo
			flujo = edificio.flujo
		consumo = (flujo = edificio.flujo) ? edificio.flujo_consumo : edificio.flujo_2_consumo
		maximo = (flujo = edificio.flujo) ? edificio.flujo_consumo_max : edificio_flujo_2_consumo[edificio.index]
		if cantidad = consumo
			exit
		index = edificio.index
		if edificio_flujo[index]{
			a = cantidad - consumo
			if flujo = edificio.flujo
				edificio.flujo_consumo = cantidad
			else
				edificio.flujo_2_consumo = cantidad
			//Fábrica
			if maximo >= 0
				flujo.consumo += a
			//Generador
			else
				flujo.generacion -= a
		}
	}
}