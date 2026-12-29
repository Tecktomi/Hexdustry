function pasar_turno(){
	with control{
		var a = 0, _produccion = campanna_produccion()
		for(a = 0; a < rss_max; a++)
			campanna_recursos[a] += _produccion[a]
		campanna_turno++
		expandir_enemigo()
		guardar_campanna()
	}
}
