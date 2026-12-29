function ia_coste_taladro(_cintas, n){
	with control{
		n = min(n, IA_LINEA_TALADROS)
		return (_cintas + (equipo_precio_num[JUGADOR_IA][id_taladro, 0] + IA_LINEA_CINTAS) * n) / n
	}
}
