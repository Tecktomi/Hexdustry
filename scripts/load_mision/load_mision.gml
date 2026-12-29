function load_mision(buffer){
	with control{
		var a = 0, b = 0, c = 0
		var len = real(buffer_read(buffer, buffer_u8))
		var _objetivo = 0, _target_id = 0, _target_num = 0, _tiempo = 0, _camera_x = 0, _camera_y = 0, len_2 = 0, _tiempo_edit = false, _tiempo_victoria = false
		var _tiempo_show = false, _camera_move = false, _switch_oleadas = false, _nombre = "", _nombre_idioma = array_create(0, "")
		var _texto = array_create(0, array_create(0, "")), _tiles = array_create(0, 0)
		if len > 0
			mision_texto_victoria = string(buffer_read(buffer, buffer_string))
		array_resize(misiones, len)
		for(a = 0; a < len; a++){
			_nombre_idioma = array_create(IDIOMAS, "")
			for(b = 0; b < IDIOMAS; b++)
				_nombre_idioma[b] = string(buffer_read(buffer, buffer_string))
			_nombre = _nombre_idioma[idioma]
			_objetivo = real(buffer_read(buffer, buffer_u8))
			_target_id = real(buffer_read(buffer, buffer_u8))
			_target_num = real(buffer_read(buffer, buffer_u16))
			_tiempo_edit = bool(buffer_read(buffer, buffer_bool))
			_tiempo = real(buffer_read(buffer, buffer_u16))
			_tiempo_victoria = bool(buffer_read(buffer, buffer_bool))
			_tiempo_show = bool(buffer_read(buffer, buffer_bool))
			_camera_move = bool(buffer_read(buffer, buffer_bool))
			_camera_x = _camera_move ? real(buffer_read(buffer, buffer_u16)) : 0
			_camera_y = _camera_move ? real(buffer_read(buffer, buffer_u16)) : 0
			_switch_oleadas = bool(buffer_read(buffer, buffer_bool))
			len_2 = real(buffer_read(buffer, buffer_u8))
			_texto = array_create(len_2)
			for(b = 0; b < len_2; b++){
				_texto[b] = array_create(IDIOMAS, "")
				for(c = 0; c < IDIOMAS; c++)
					array_set(_texto[b], c, string(buffer_read(buffer, buffer_string)))
			}
			len_2 = real(buffer_read(buffer, buffer_u8))
			_tiles = array_create(len_2, 0)
			for(b = 0; b < len_2; b++)
				_tiles[b] = real(buffer_read(buffer, buffer_u16))
			misiones[a] = def_mision(_nombre, _nombre_idioma, _objetivo, _target_id, _target_num, _texto, _tiempo_edit, _tiempo, _tiempo_victoria, _tiempo_show, _camera_move, _camera_x, _camera_y, _switch_oleadas, _tiles)
		}
	}
}