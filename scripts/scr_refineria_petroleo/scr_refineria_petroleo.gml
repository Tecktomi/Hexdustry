function scr_refineria_petroleo(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var flujo = edificio.flujo, flujo_power = flujo.eficiencia
		if flujo.liquido = idl_petroleo and edificio.carga_total < edificio_carga_max[index]{
			var carga = edificio.carga
			//Apagar
			if edificio.energia_consumo_max > 0 and red_power = 0{
				edificio_encender(edificio, false)
				break
			}
			//Encender
			if not edificio.start{
				change_energia(edificio.energia_consumo_max * (1 - 0.25 * edificio.modulo), edificio)
				edificio_encender(edificio)
				edificio.start = true
				if carga[idr_sal] > 0{
					carga[idr_sal] -= 0.1
					edificio.carga_total -= 0.1
					edificio.proceso += floor(edificio_proceso[index] / 4)
				}
			}
			edificio.proceso += min(flujo_power, red_power)
			//Producir / Apagar
			if edificio.proceso >= edificio_proceso[index]{
				if random(REFINERIA_PLASTICO) < abs(edificio.select - REFINERIA_PLASTICO)
					carga[edificio.select < REFINERIA_PLASTICO ? idr_azufre : idr_compuesto_incendiario]++
				else
					carga[idr_plastico]++
				edificio.carga_total++
				edificio_encender(edificio, false)
				edificio.proceso -= edificio_proceso[index]
				edificio.start = false
				edificio.waiting = not mover(edificio)
			}
		}
		else
			edificio_encender(edificio, false)
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}