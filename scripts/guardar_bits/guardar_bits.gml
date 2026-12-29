function guardar_bits(buffer, lista_1, lista_2){
	var a = 0, b = 0, c = 0, len = array_length(lista_1)
	for(a = 0; a < len; a++){
		if lista_1[a]
			b |= 1 << (a mod 64)
		if lista_2[a]
			c |= 1 << (a mod 64)
		if a mod 64 = 63 or a = len - 1{
			buffer_write(buffer, buffer_u64, b)
			buffer_write(buffer, buffer_u64, c)
			b = 0
			c = 0
		}
	}
}
