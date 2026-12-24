function mover_check(rss, edificio = control.null_edificio, target = control.null_edificio){
	return array_contains(edificio.outputs, target) and mover_check_light(rss, target)
}
