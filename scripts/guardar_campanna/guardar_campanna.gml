function guardar_campanna(){
	with control{
		var a
		ini_open("settings.ini")
		ini_write_real("Campanna", "nivel", world_nivel)
		ini_write_real("Campanna", "turno", campanna_turno)
		ini_write_real("Campanna", "en_curso", campanna_en_curso)
		ini_write_real("Campanna", "defensa", campanna_defensa)
		ini_write_real("Campanna", "defensa_iniciada", campanna_defensa_iniciada)
		ini_write_real("Campanna", "mensaje", campanna_mensaje)
		var len_world_visible = array_length(world_visible)
		for(a = 0; a < len_world_visible; a++){
			ini_write_real("World estado", string(a), world_visible[a])
			ini_write_real("World enemigo", string(a), world_enemigo[a])
			ini_write_real("World mejora", string(a), world_mejora[a])
		}
		for(a = 0; a < rss_max; a++)
			ini_write_real("Campanna recursos", string(a), campanna_recursos[a])
		for(a = 0; a < edificio_max; a++)
			ini_write_real("Campanna tecnologia", string(a), campanna_tecnologia[a])
		ini_close()
	}
}
