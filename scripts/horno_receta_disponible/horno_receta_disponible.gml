function horno_receta_disponible(carga){
	return (carga[idr_cobre] > 1 and carga[idr_bronce] < 10) or
		(carga[idr_hierro] > 1 and carga[idr_acero] < 10) or
		(carga[idr_arena] > 1 and carga[idr_vidrio] < 10) or
		(carga[idr_alumina] > 1 and carga[idr_aluminio] < 10)
}
