function campo_crear(_equipo, _agua, _a, _b){
	with control{
		var _campo = {
			dis : ds_grid_create(xsize, ysize),
			lab : ds_grid_create(xsize, ysize),
			equipo : _equipo,
			agua : _agua,
			a : _a,
			b : _b,
			usos : 0
		}
		array_push(campos, _campo)
		campo_calcular(_campo)
		return _campo
	}
}