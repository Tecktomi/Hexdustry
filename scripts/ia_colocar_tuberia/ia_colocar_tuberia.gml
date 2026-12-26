function ia_colocar_tuberia(_ruta, _liquido, _tiles_usados){
	with control{
		var len_ruta = array_length(_ruta)
		for(var i = 0; i < len_ruta; i += 3){
			array_push(ia_build_queue, [_ruta[i + 2] ? id_tuberia_subterranea : id_tuberia, 0, _ruta[i], _ruta[i + 1], _liquido])
			_tiles_usados[# _ruta[i], _ruta[i + 1]] = true
		}
	}
}
