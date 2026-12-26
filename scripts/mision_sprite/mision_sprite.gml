function mision_sprite(){
	with control{
		if tag_mision_recurso[mision.objetivo]
			return recurso_sprite[mision.target_id]
		if tag_mision_edificio[mision.objetivo]
			return edificio_sprite[mision.target_id]
		return -1
	}
}
