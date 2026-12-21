function procesar_pendientes(){
	with control{
		var a, edificio
		for(a = array_length(edificios_pendientes) - 1; a >= 0; a--){
			edificio = array_pop(edificios_pendientes)
			if edificio.eliminar{
				edificio.eliminar = false
				if edificio.punteros[ptre_activo] >= 0{
					array_disorder_remove(edificios_activos[edificio.index], edificio, ptre_activo)
					if edificio.punteros[ptre_cargando] >= 0
						array_disorder_remove(edificios_cargando, edificio, ptre_cargando)
				}
			}
			if edificio.agregar{
				edificio.agregar = false
				if edificio.punteros[ptre_activo] = -1 and edificio.vida > 0{
					array_disorder_push(edificios_activos[edificio.index], edificio, ptre_activo)
					camino_despertar(edificio)
				}
			}
		}
	}
}
