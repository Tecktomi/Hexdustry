function ia_reclamar_chunk(a, b, _valor){
	with control{
		var ka = floor(a / CHUNK_WIDTH), kb = floor(b / CHUNK_HEIGHT)
		if ia_chunk_extrae[# ka, kb] = 0
			ia_chunk_extrae[# ka, kb] = _valor
	}
}
