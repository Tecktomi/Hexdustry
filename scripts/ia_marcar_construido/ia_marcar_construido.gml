function ia_marcar_construido(a, b){
	with control{
		var ka = floor(a / CHUNK_WIDTH), kb = floor(b / CHUNK_HEIGHT)
		if ia_chunk_construidos[# ka, kb]
			exit
		array_push(ia_chunk_construidos_array, [ka, kb])
		ia_chunk_construidos[# ka, kb] = true
	}
}
