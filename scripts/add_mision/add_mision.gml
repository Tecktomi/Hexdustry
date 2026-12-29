function add_mision(){
	with control{
		var a = 0, b = 0, c = 0
		mision = def_mision()
		a = irandom(1)
		//Producir recursos
		if a = 0{
			mision.objetivo = idm_conseguir
			do b = irandom(rss_max - 1)
			until recurso_tier[b] <= floor((misiones_pasadas + 2) / 3) and not tag_recurso_sin_mision[b]
			mision.target_id = b
			mision.target_num = irandom_range(min(20, 200 * (1 + misiones_pasadas) / (2 + recurso_tier[b])), max(10, 100 * (1 + misiones_pasadas) / (2 + recurso_tier[b])))
		}
		//Construir
		else if a = 1{
			mision.objetivo = idm_construir
			c = irandom(min(array_length(tecnologia_nivel_edificios) - 1, floor((misiones_pasadas + 2) / 3)))
			do b = tecnologia_nivel_edificios[c, irandom(array_length(tecnologia_nivel_edificios[c]) - 1)]
			until tag_edificio_construible[b]
			mision.target_id = b
			mision.target_num = irandom_range(min(1, 40 * (1 + misiones_pasadas) / edificio_precio[b]), max(1, 20 * (1 + misiones_pasadas) / edificio_precio[b]))
		}
		misiones = array_create(1, mision)
	}
}