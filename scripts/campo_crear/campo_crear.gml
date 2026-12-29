function campo_crear(_equipo, _agua, a, b, _previo = false){
	with control{
		var _campo = null_campo
		if not _previo and is_struct(campo_previo) and campo_previo.campo.equipo = _equipo and campo_previo.campo.agua = _agua and campo_previo.campo.a = a and campo_previo.campo.b = b{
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
			a : a,
			b : b,
			usos : 0
		}
		if _previo{
			ds_grid_clear(_campo.dis, infinity)
			ds_grid_clear(_campo.lab, 0)
			_campo.dis[# a, b] = 0
			campo_previo = {campo : _campo, cubos : [[a + b * xsize]], paso : 0}
		}
		else{
			array_push(campos, _campo)
			campo_calcular(_campo)
		}
		return _campo
	}
}
