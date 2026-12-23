function campo_calcular(_campo){
	with control{
		var _fuentes = campo_fuentes(_campo)
		ds_grid_clear(_campo.dis, infinity)
		ds_grid_clear(_campo.lab, 0)
		campo_sembrar(_campo, _fuentes)
	}
}
