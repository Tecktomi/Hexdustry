function ia_coste_taladro(_cintas, n){
	with control{
		n = min(n, IA_LINEA_TALADROS)
		return (_cintas + (edificio_precio_num[id_taladro, 0] + IA_LINEA_CINTAS) * n) / n
	}
}
