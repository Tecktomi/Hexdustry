function save(file = false){
	with control{
		var buffer = -1, _sprite = 0, _text = ""
		guardado = true
		buffer = buffer_create(1024, buffer_grow, 1)
		save_game_buffer(buffer)
		if territorio_actual != -1{
			if territorio_actual = campanna_en_curso or territorio_actual = campanna_defensa or BROWSER
				buffer_save(buffer, $"Tutorial/territorio{territorio_actual}.save")
		}
		else if tutorial = 0{
			buffer_save(buffer, "last_save.save")
			hay_guardado = true
		}
		else
			buffer_save(buffer, $"Tutorial/mision{tutorial}.save")
		if file and BROWSER{
			_text = day_format()
			buffer_save(buffer, $"Saves/{_text}.save")
			_sprite = minimapa()
			sprite_save(_sprite, 0, $"Saves/{_text}.png")
			sprite_delete(_sprite)
		}
		buffer_delete(buffer)
	}
}