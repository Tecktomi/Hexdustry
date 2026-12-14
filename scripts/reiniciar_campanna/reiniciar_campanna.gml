function reiniciar_campanna(){
	with control{
		for(var a = array_length(world_visible) - 1; a >= 0; a--)
			file_delete($"Tutorial/territorio{a}.save")
		campanna_estado_inicial()
		campanna_panel = false
		icosaedro_objetivo = array_get_index(world_tutorial, 1)
		guardar_campanna()
	}
}
