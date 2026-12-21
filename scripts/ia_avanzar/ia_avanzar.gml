function ia_avanzar(_edificio){
	with control{
		if _edificio.index = id_tunel
			return _edificio.idle ? [-1, -1] : [_edificio.link.a, _edificio.link.b]
		return ia_saltar_cruces(_edificio.a, _edificio.b, _edificio.index = id_tunel_salida ? (_edificio.dir + 3) mod 6 : _edificio.dir)
	}
}
