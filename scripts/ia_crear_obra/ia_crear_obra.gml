function ia_crear_obra(_plantillas, _fuentes, _producto, _extras = [], _destino = undefined, _puntos = _fuentes){
	with control{
		var _xy = [], _radio = 0, i
		for(i = 0; i < array_length(_plantillas); i++)
			_radio = max(_radio, _plantillas[i].radio)
		for(i = 0; i < array_length(_fuentes); i++)
			array_push(_xy, pre_abtox[# _fuentes[i].a + 1, _fuentes[i].b + 1], pre_abtoy[# _fuentes[i].a + 1, _fuentes[i].b + 1])
		return {plantillas : _plantillas, fuentes : _fuentes, producto : _producto, extras : _extras, destino : _destino, puntos : _puntos, xy : _xy, radio : _radio}
	}
}
