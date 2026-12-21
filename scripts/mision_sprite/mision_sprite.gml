function mision_sprite(){
	with control{
		if in(mision.objetivo, idm_conseguir, idm_tener_acumulado)
			return recurso_sprite[mision.target_id]
		if in(mision.objetivo, idm_construir, idm_tener_construido, idm_cargar_edificio, idm_destruir_edificio)
			return edificio_sprite[mision.target_id]
		return -1
	}
}
