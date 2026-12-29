function mula_hueco(_rss, edificio){
	with control{
		var _comun = 0
		if edificio.index = id_nucleo
			return DRON_CARGA_MAX
		_comun = recurso_comun(_rss, edificio.index)
		return max(0, floor(min(edificio_carga_max[edificio.index] - edificio.carga_total, edificio.carga_max[_rss] - edificio.carga[_rss], edificio.carga_max[_comun] - edificio.carga[_comun])))
	}
}