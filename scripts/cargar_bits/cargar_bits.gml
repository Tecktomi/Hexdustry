function cargar_bits(buffer, lista_1, lista_2){
	var a, b = 0, c = 0
	var len_lista_1 = array_length(lista_1)
	for(a = 0; a < len_lista_1; a++){
		if a mod 64 = 0{
			b = buffer_read(buffer, buffer_u64)
			c = buffer_read(buffer, buffer_u64)
		}
		lista_1[@ a] = (b & (1 << (a mod 64))) != 0
		lista_2[@ a] = (c & (1 << (a mod 64))) != 0
	}
}
