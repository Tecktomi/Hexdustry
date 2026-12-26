function hover_campanna_tecnologia(param = {c : 0}){
	with control{
		var c = param.c, d
		sprite_boton_text = edificio_nombre[c]
		if campanna_tecnologia[c]
			exit
		if campanna_en_curso != -1
			sprite_boton_text += $"\n  {L.campanna_en_curso}"
		if tecnologia_mision[c] >= world_nivel
			sprite_boton_text += $"\n  {L.campanna_mision} {tecnologia_mision[c]}"
		var len_tecnologia_prev = array_length(tecnologia_prev[c])
		for(d = 0; d < len_tecnologia_prev; d++)
			if not campanna_tecnologia[tecnologia_prev[c, d]]
				sprite_boton_text += $"\n  {L.falta_tecnologia}: {edificio_nombre[tecnologia_prev[c, d]]}"
		sprite_boton_text += campanna_texto_recursos(edificio_precio_id[c], tecnologia_campanna_num[c],, true)
	}
}
