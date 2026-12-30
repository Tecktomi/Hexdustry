function quemar_combustible(edificio = control.null_edificio){
	with control{
		var carga = edificio.carga, _rss = carga[idr_compuesto_incendiario] > 0 ? idr_compuesto_incendiario : idr_carbon
		if edificio.eliminar or carga[_rss] <= 0
			return -1
		edificio.fuel = recurso_combustion[_rss]
		carga[_rss]--
		edificio.carga_total--
		mover_in(edificio)
		return _rss
	}
}
