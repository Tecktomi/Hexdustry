function edificios_text(_edificios){
	with control{
		var temp_text = "  Edificios:\n", temp_array = array_create(edificio_max, 0), a = 0
		for(a = array_length(_edificios) - 1; a >= 0; a--)
			temp_array[_edificios[a].index]++
		for(a = 0; a < edificio_max; a++)
			if temp_array[a] > 0
				temp_text += $"    {edificio_nombre[a]}: {temp_array[a]}\n"
		return temp_text
	}
}
