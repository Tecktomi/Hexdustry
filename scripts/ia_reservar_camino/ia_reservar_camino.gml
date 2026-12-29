function ia_reservar_camino(_campo, a, b, _camino){
	with control{
		var i = 0, j = 0, k = 0, aa = 0, bb = 0, _celdas = array_create(0, 0), _dis = 0, _sig = array_create(0, 0)
		var len = 0
		for(k = xsize * ysize; _campo.dis[# a, b] > 0 and k > 0 and not _camino[# a, b]; k--){
			_camino[# a, b] = true
			#region Reservar lo que no ocupa la IA
				_celdas = get_size(a, b, 0, IA_RESERVA_ANCHO)
				len = array_length(_celdas)
				for(i = 0; i < len; i += 2){
					aa = _celdas[i]
					bb = _celdas[i + 1]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ia_reservado[# aa, bb] or (edificio_bool[# aa, bb] and edificio_id[# aa, bb].jugador = JUGADOR_IA)
						continue
					ia_reservado[# aa, bb] = true
					ia_suelo[# aa, bb] |= IA_SUELO_RESERVA
				}
			#endregion
			#region Celda más cercana al destino
				_sig = undefined
				_dis = _campo.dis[# a, b]
				for(j = 0; j < 6; j++){
					aa = a + DESFACE_A[b & 1, j]
					bb = b + DESFACE_B[b & 1, j]
					if aa >= 0 and bb >= 0 and aa < xsize and bb < ysize and _campo.dis[# aa, bb] < _dis{
						_dis = _campo.dis[# aa, bb]
						_sig = [aa, bb]
					}
				}
			#endregion
			if is_undefined(_sig)
				break
			a = _sig[0]
			b = _sig[1]
		}
	}
}
