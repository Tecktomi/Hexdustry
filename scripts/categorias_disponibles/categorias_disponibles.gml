function categorias_disponibles(){
	with control{
		var a, b, len = array_length(categoria_nombre)
		categoria_nombre_disponible = array_create(0, "")
		categoria_index_disponible = array_create(0, 0)
		categoria_edificios_disponible = array_create(len)
		for(a = 0; a < len - 1; a++){
			categoria_edificios_disponible[a] = array_create(0, 0)
			var len_categoria_edificios = array_length(categoria_edificios[a])
			for(b = 0; b < len_categoria_edificios; b++)
				if mision_edificios[categoria_edificios[a, b]]
					array_push(categoria_edificios_disponible[a], categoria_edificios[a, b])
			if array_length(categoria_edificios_disponible[a]) > 0{
				array_push(categoria_nombre_disponible, categoria_nombre[a])
				array_push(categoria_index_disponible, a)
			}
		}
		categoria_edificios_disponible[len - 1] = categoria_edificios[len - 1]
	}
}