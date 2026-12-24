function ia_sigue_aceptando(e){
	with control{
		var p = ia_avanzar(e)
		return p[0] < 0 or p[1] < 0 or p[0] >= xsize or p[1] >= ysize or not edificio_bool[# p[0], p[1]] or ia_acepta(edificio_id[# p[0], p[1]], e.dir)
	}
}
