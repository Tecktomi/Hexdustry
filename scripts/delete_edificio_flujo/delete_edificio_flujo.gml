function delete_edificio_flujo(edificio = control.null_edificio, flujo = control.null_flujo){
	with control{
		var index = edificio.index, a = 0, temp_edificio = null_edificio
		var flujo_link = (flujo = edificio.flujo) ? edificio.flujo_link : edificio.flujo_2_link
		var flujo_almacen = 0, isla_almacen = 0, aaa = 0, bbb = 0, len = 0, agregado = array_create(0, false), visited = array_create(0, false)
		var isla = array_create(0, null_edificio), pila = array_create(0, null_edificio), temp_flujo_link = array_create(0, null_edificio)
		var temp_list = array_create(0, 0), nodo = null_edificio, temp_flujo_2 = null_flujo
		change_flujo(0, edificio, flujo)
		array_disorder_remove_flujo(flujo, edificio)
		if array_length(flujo.edificios) = 0{
			array_disorder_remove(flujos, flujo, 0)
			delete(flujo.edificios)
		}
		else{
			flujo.almacen_max -= edificio_flujo_almacen[index]
			flujo.almacen = min(flujo.almacen, flujo.almacen_max)
			if not tag_edificio_liquido_seleccionable[index]
				flujo.liquido_forzado--
			//Reordenamiento de redes de cañerías
			if array_length(flujo_link) > 1{
				//Eliminar conecciones directas
				for(a = array_length(flujo_link) - 1; a >= 0; a--){
					temp_edificio = flujo_link[a]
					array_remove((temp_edificio.flujo = flujo) ? temp_edificio.flujo_link : temp_edificio.flujo_2_link, edificio)
				}
				array_resize((flujo = edificio.flujo) ? edificio.flujo_link : edificio.flujo_2_link, 0)
				//Revisar nuevo estado de red
				agregado = array_create(array_length(edificios_totales), false)
				visited = array_create(array_length(edificios_totales), false)
				nodo = null_edificio
				for(a = array_length(flujo.edificios) - 1; a >= 0; a--)
					flujo_almacen += edificio_flujo_almacen[flujo.edificios[a].index]
				while array_length(flujo.edificios) > 0{
					nodo = flujo.edificios[array_length(flujo.edificios) - 1]
					if not visited[nodo.punteros[ptre_total]]{
						isla = array_create(0, null_edificio)
						isla_almacen = 0
						pila = [nodo]
						agregado[nodo.punteros[ptre_total]] = true
						while array_length(pila) > 0{
							nodo = array_pop(pila)
							isla_almacen += edificio_flujo_almacen[nodo.index]
							array_push(isla, nodo)
							array_disorder_remove_flujo(flujo, nodo)
							if not visited[nodo.punteros[ptre_total]]{
								visited[nodo.punteros[ptre_total]] = true
								temp_flujo_link = (nodo.flujo = flujo) ? nodo.flujo_link : nodo.flujo_2_link
								for(a = array_length(temp_flujo_link) - 1; a >= 0; a--){
									temp_edificio = temp_flujo_link[a]
									if not visited[temp_edificio.punteros[ptre_total]] and not agregado[temp_edificio.punteros[ptre_total]]{
										array_push(pila, temp_edificio)
										agregado[temp_edificio.punteros[ptre_total]] = true
									}
								}
							}
						}
						temp_flujo_2 = def_flujo()
						temp_flujo_2.edificios = isla
						temp_flujo_2.liquido = flujo.liquido
						if flujo_almacen > 0
							temp_flujo_2.almacen = floor(flujo.almacen * isla_almacen / flujo_almacen)
						for(a = array_length(isla) - 1; a >= 0; a--){
							temp_edificio = isla[a]
							if temp_edificio.flujo = flujo{
								temp_edificio.flujo = temp_flujo_2
								temp_edificio.punteros[ptre_flujo_1] = a
								if temp_edificio.flujo_consumo_max > 0
									temp_flujo_2.consumo += temp_edificio.flujo_consumo
								else
									temp_flujo_2.generacion -= temp_edificio.flujo_consumo
							}
							else{
								temp_edificio.flujo_2 = temp_flujo_2
								temp_edificio.punteros[ptre_flujo_2] = a
								if edificio_flujo_2_consumo[temp_edificio.index] > 0
									temp_flujo_2.consumo += temp_edificio.flujo_2_consumo
								else
									temp_flujo_2.generacion -= temp_edificio.flujo_2_consumo
							}
							temp_flujo_2.almacen_max += edificio_flujo_almacen[temp_edificio.index]
							if not tag_edificio_liquido_seleccionable[temp_edificio.index]
								temp_flujo_2.liquido_forzado++
						}
						array_disorder_push(flujos, temp_flujo_2, 0)
					}
				}
			delete(flujo.edificios)
			array_disorder_remove(flujos, flujo, 0)
			}
		}
		//Eliminar links
		flujo_link = (flujo = edificio.flujo) ? edificio.flujo_link : edificio.flujo_2_link
		for(a = array_length(flujo_link) - 1; a >= 0; a--){
			temp_edificio = flujo_link[a]
			array_remove((temp_edificio.flujo = flujo) ? temp_edificio.flujo_link : temp_edificio.flujo_2_link, edificio)
		}
		array_resize((flujo = edificio.flujo) ? edificio.flujo_link : edificio.flujo_2_link, 0)
		if index = id_tuberia_subterranea
			edificio.link.link = null_edificio
		temp_list = get_arround(edificio.a, edificio.b, edificio.dir, edificio_size[index])
		len = array_length(temp_list)
		for(a = 0; a < len;){
			aaa = temp_list[a++]
			bbb = temp_list[a++]
			if aaa < 0 or bbb < 0 or aaa >= xsize or bbb >= ysize or not edificio_bool[# aaa, bbb]
				continue
			temp_edificio = edificio_id[# aaa, bbb]
			if temp_edificio.index = id_tuberia
				tuberia_arround(temp_edificio)
		}
	}
}