function scr_fabrica_drones(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var flujo = edificio.flujo, flujo_power = flujo.eficiencia
		var carga = edificio.carga
		var b = 0, c = 0, flag = true, _precio = equipo_dron_precio_num[edificio.jugador]
		if edificio.select >= 0 and not edificio.waiting_dron{
			for(b = array_length(dron_precio_id[edificio.select]) - 1; b >= 0; b--)
				if carga[dron_precio_id[edificio.select, b]] < _precio[edificio.select, b]{
					flag = false
					break
				}
			if flag and index = id_fabrica_de_drones_grande and flujo.liquido != idl_acido
				flag = false
			if flag{
				//Encender
				if not edificio.start{
					edificio_encender(edificio,,, (index = id_fabrica_de_drones_grande or (index = id_fabrica_de_drones and flujo.liquido = idl_lubricante)))
					edificio.start = true
				}
				if index = id_fabrica_de_drones_grande
					edificio.proceso += min(red_power, flujo_power) * (1 + 0.3 * edificio.modulo)
				else
					edificio.proceso += red_power * (1 + 0.3 * edificio.modulo) * (1 + 0.6 * (flujo.liquido = idl_lubricante ? flujo.eficiencia : 0))
				//Producir / Apagar
				if edificio.proceso >= dron_time[edificio.select]{
					edificio.start = false
					for(b = array_length(dron_precio_id[edificio.select]) - 1; b >= 0; b--){
						c = _precio[edificio.select, b]
						edificio.carga_total -= c
						carga[dron_precio_id[edificio.select, b]] -= c
					}
					edificio.waiting_dron = true
					edificio.proceso -= dron_time[edificio.select]
					mover_carga(edificio)
					edificio_encender(edificio, false,, (index = id_fabrica_de_drones_grande or (index = id_fabrica_de_drones and flujo.liquido = idl_lubricante)))
				}
			}
		}
		else
			edificio_encender(edificio, false,, (index = id_fabrica_de_drones_grande or (index = id_fabrica_de_drones and flujo.liquido = idl_lubricante)))
	}
}