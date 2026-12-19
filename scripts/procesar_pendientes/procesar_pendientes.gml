function procesar_pendientes(){
	with control{
		var a, edificio
		for(a = array_length(edificios_pendientes) - 1; a >= 0; a--){
			edificio = array_pop(edificios_pendientes)
			if edificio.eliminar and edificio.punteros[ptre_activo] >= 0{
				edificio.eliminar = false
				array_disorder_remove(edificios_activos[edificio.index], edificio, ptre_activo)
				edificio.punteros[ptre_activo] = -1
			}
			if edificio.agregar and edificio.punteros[ptre_activo] = -1{
				edificio.agregar = false
				array_disorder_push(edificios_activos[edificio.index], edificio, ptre_activo)
			}
		}
	}
}
