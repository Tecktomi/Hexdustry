function terminar_ataque(){
	with control{
		if not BROWSER
			file_delete($"Tutorial/territorio{campanna_en_curso}.save")
		campanna_en_curso = -1
		guardar_campanna()
	}
}
