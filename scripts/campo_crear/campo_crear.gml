function campo_crear(_equipo, _agua, _a, _b, _previo = false){
	with control{
		var _campo
		if not _previo and is_struct(campo_previo) and campo_previo.campo.equipo = _equipo and campo_previo.campo.agua = _agua and campo_previo.campo.a = _a and campo_previo.campo.b = _b{
			_campo = campo_previo.campo
			campo_propagar(_campo, campo_previo.cubos, 0, campo_previo.paso)
			campo_previo = undefined
			array_push(campos, _campo)
			return _campo
		}
		_campo = {
			dis : ds_grid_create(xsize, ysize),
			lab : ds_grid_create(xsize, ysize),
			equipo : _equipo,
			agua : _agua,
			a : _a,
			b : _b,
			usos : 0
		}
		if _previo{
			ds_grid_clear(_campo.dis, infinity)
			ds_grid_clear(_campo.lab, 0)
			_campo.dis[# _a, _b] = 0
			campo_previo = {campo : _campo, cubos : [[_a + _b * xsize]], paso : 0}
		}
		else{
			array_push(campos, _campo)
			campo_calcular(_campo)
		}
		return _campo
	}
}
