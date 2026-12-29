function ia_marcar_agua(_agua){
	with control{
		var a = 0, b = 0
		ds_grid_clear(_agua, 0)
		for(b = 0; b < ysize; b++)
			for(a = 0; a < xsize; a++)
				if not terreno_cinta[terreno[# a, b]]
					_agua[# a, b] = 1
	}
}
