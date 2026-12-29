function mapa_desempaquetar(){
	with control{
		var a = 0, b = 0, c = 0, buffer = buffer_decompress(mapa_buffer)
		if buffer < 0
			return false
		buffer_seek(buffer, buffer_seek_start, 0)
		spawn_x = real(buffer_read(buffer, buffer_u16))
		spawn_y = real(buffer_read(buffer, buffer_u16))
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++){
				terreno[# a, b] = real(buffer_read(buffer, buffer_u8))
				c = real(buffer_read(buffer, buffer_s8))
				ore[# a, b] = c
				ore_amount[# a, b] = c >= 0 ? real(buffer_read(buffer, buffer_u16)) : 0
			}
		buffer_delete(buffer)
		generar_mapa(seed, array_create(0, array_create(6, 0)))
		carga_inicial = array_create(rss_max, 0)
		carga_inicial[idr_cobre] = 100
		return true
	}
}
