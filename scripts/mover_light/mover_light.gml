function mover_light(edificio = control.null_edificio){
	with control{
		if array_length(edificio.outputs) = 0 or edificio.carga_total <= 0
			return false
		if not mover_check_light(edificio.carga_id, edificio.outputs[0])
			return false
		mover_entregar(edificio, edificio.outputs[0], edificio.carga_id)
		mover_in(edificio)
		return true
	}
}
