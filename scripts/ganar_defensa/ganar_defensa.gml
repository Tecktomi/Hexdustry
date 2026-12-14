function ganar_defensa(){
	with control{
		campanna_sumar(world_costo_id[campanna_defensa], world_costo_num[campanna_defensa])
		if not BROWSER
			file_delete($"Tutorial/territorio{campanna_defensa}.save")
		campanna_defensa = -1
		campanna_defensa_iniciada = false
		guardar_campanna()
		save()
	}
}
