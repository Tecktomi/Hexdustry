function ia_plantilla_celda(a, b, oa, ob){
	return [oa + a + (((ob & 1) and (b & 1)) ? 1 : 0), ob + b]
}
