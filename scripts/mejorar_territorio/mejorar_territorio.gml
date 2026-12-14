function mejorar_territorio(territorio){
	with control{
		if not campanna_mejorable(territorio)
			exit
		campanna_sumar(world_produccion_id[territorio], campanna_mejora_costo(territorio), -1)
		world_mejora[territorio]++
		guardar_campanna()
	}
}
