function mapa_empaquetar(){
	with control{
		var a = 0, b = 0, c = 0, buffer = buffer_create(4 * xsize * ysize, buffer_grow, 1)
		buffer_write(buffer, buffer_u16, spawn_x)
		buffer_write(buffer, buffer_u16, spawn_y)
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++){
				c = ore[# a, b]
				buffer_write(buffer, buffer_u8, terreno[# a, b])
				buffer_write(buffer, buffer_s8, c)
				if c >= 0
					buffer_write(buffer, buffer_u16, ore_amount[# a, b])
			}
		if mapa_buffer != -1
			buffer_delete(mapa_buffer)
		mapa_buffer = buffer_compress(buffer, 0, buffer_tell(buffer))
		buffer_delete(buffer)
	}
}
