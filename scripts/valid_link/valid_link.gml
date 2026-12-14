function valid_link(edificio = control.null_edificio, pc, pos){
	var b = array_length(edificio.procesador_link)
	if b = 0 or not valid_number(pc[pos + 1])
		return null_edificio
	if pc[pos] = 0{
		if not valid_number(edificio.variables[pc[pos + 1]])
			return null_edificio
		return edificio.procesador_link[clamp(edificio.variables[pc[pos + 1]], 0, b - 1)]
	}
	else
		return edificio.procesador_link[clamp(pc[pos + 1], 0, b - 1)]
}