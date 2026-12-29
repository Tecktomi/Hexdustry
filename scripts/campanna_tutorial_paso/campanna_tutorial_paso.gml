function campanna_tutorial_paso(){
	with control{
		var _mision = array_get_index(world_tutorial, 2), _tecnologia = 0
		if world_nivel != 2 or campanna_en_curso != -1 or campanna_defensa != -1 or campanna_mensaje != CAMPANNA_MENSAJE_NINGUNO or world_visible[_mision] != 1
			return TUTORIAL_CAMPANNA_NINGUNO
		if not campanna_tecnologia[id_horno] or not campanna_tecnologia[id_rifle]{
			_tecnologia = campanna_tecnologia[id_horno] ? id_rifle : id_horno
			if not campanna_alcanza(edificio_precio_id[_tecnologia], tecnologia_campanna_num[_tecnologia])
				return TUTORIAL_CAMPANNA_TURNO
			if not campanna_panel
				return TUTORIAL_CAMPANNA_ABRIR
			return _tecnologia = id_horno ? TUTORIAL_CAMPANNA_HORNO : TUTORIAL_CAMPANNA_RIFLE
		}
		if not campanna_atacable(_mision)
			return TUTORIAL_CAMPANNA_TURNO
		if campanna_panel
			return TUTORIAL_CAMPANNA_CERRAR
		return TUTORIAL_CAMPANNA_ATACAR
	}
}
