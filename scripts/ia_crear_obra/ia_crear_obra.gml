function ia_crear_obra(_plantillas, _fuentes, _producto, _extras = array_create(0, 0), _destino = undefined, _puntos = _fuentes, _tomas = undefined){
	with control{
		var _xy = array_create(0, 0), i = 0
		var len = array_length(_fuentes)
		for(i = 0; i < len; i++)
			array_push(_xy, pre_abtox[# _fuentes[i].a + 1, _fuentes[i].b + 1], pre_abtoy[# _fuentes[i].a + 1, _fuentes[i].b + 1])
		return {plantillas : _plantillas, fuentes : _fuentes, producto : _producto, extras : _extras, destino : _destino, puntos : _puntos, tomas : _tomas, hueco : undefined, alcance : (array_length(_plantillas) > 0 and _plantillas[0].piezas[0][0] = id_silo_de_misiles) ? IA_SILO_ALCANCE : 1, pegado : false, xy : _xy}
	}
}
