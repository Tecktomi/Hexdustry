function procesar_pendientes(){
	with control{
		var a = 0, edificio = null_edificio, _pareja = null_edificio
		for(a = array_length(edificios_pendientes) - 1; a >= 0; a--){
			edificio = array_pop(edificios_pendientes)
			if edificio.agregar and edificio.vida > 0{
				edificio.agregar = false
				edificio.eliminar = false
				if edificio.punteros[ptre_activo] = -1{
					array_disorder_push(edificios_activos[edificio.index], edificio, ptre_activo)
					camino_despertar(edificio)
				}
			}
			else if edificio.eliminar and not (tag_apagado_gradual[edificio.index] and edificio.fuel > 0 and edificio.vida > 0 and edificio.punteros[ptre_activo] >= 0){
				edificio.eliminar = false
				if edificio.punteros[ptre_activo] >= 0{
					array_disorder_remove(edificios_activos[edificio.index], edificio, ptre_activo)
					if edificio.punteros[ptre_cargando] >= 0
						array_disorder_remove(edificios_cargando, edificio, ptre_cargando)
				}
				#region Dejar de consumir y producir
					_pareja = (edificio.index = id_ensambladora and edificio.mode) ? edificio.link : edificio
					if edificio.vida > 0 and (_pareja = edificio or _pareja.punteros[ptre_activo] = -1)
						repeat(2){
							edificio_encender(edificio, false)
							change_flujo(0, edificio, edificio.flujo_2)
							edificio.start = false
							edificio = _pareja
						}
				#endregion
			}
		}
	}
}
