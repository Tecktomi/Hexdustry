function ia_acepta(e, dir){
	with control
		return not tag_edificio_cinta_reforzada[e.index] or e.dir = dir
}
