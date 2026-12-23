function ia_linea_llena(e){
	with control{
		if e.waiting and e.carga_total >= edificio_carga_max[e.index]
			return true
		ia_medir_lineas()
		return round(ia_linea_carga[ia_grid_linea[# e.a, e.b]]) >= IA_CINTA_TALADROS
	}
}
