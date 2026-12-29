function handle_construir(buffer){
	with control{
		var _timer = real(buffer_read(buffer, buffer_u32))
		var index = real(buffer_read(buffer, buffer_u8))
		var data = {}
		var dir = 0, a = 0, b = 0, _jugador = 0, _cheat = false, cambio = null_cambio
		if tag_edificio_tunel[index]{
			data.able = bool(buffer_read(buffer, buffer_bool))
			data.tunel_a = real(buffer_read(buffer, buffer_u16))
			data.tunel_b = real(buffer_read(buffer, buffer_u16))
		}
		if tag_edificio_tuberia[index]
			data.liquido = real(buffer_read(buffer, buffer_s8))
		dir = real(buffer_read(buffer, buffer_u8))
		a = real(buffer_read(buffer, buffer_u16))
		b = real(buffer_read(buffer, buffer_u16))
		_cheat = bool(buffer_read(buffer, buffer_bool))
		_jugador = real(buffer_read(buffer, buffer_u8))
		if servidor{
			if tag_edificio_tunel[index]{
				build_able = data.able
				if edificio_bool[# data.tunel_a, data.tunel_b]
					build_target = edificio_id[# data.tunel_a, data.tunel_b]
			}
			else if tag_edificio_tuberia[index]
				set_liquido_construccion(data.liquido)
			if construir(index, dir, a, b,, _cheat, _jugador) != null_edificio
				server_construir(index, dir, a, b, _cheat, _jugador)
		}
		else{
			data.index = index
			data.dir = dir
			data.a = a
			data.b = b
			data.cheat = _cheat
			data.jugador = _jugador
			cambio = {
				step : _timer,
				tipo : cambio_construir,
				data : data
			}
			array_push(cambios, cambio)
		}
	}
}