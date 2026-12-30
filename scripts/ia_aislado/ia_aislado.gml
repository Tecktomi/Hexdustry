function ia_aislado(a, b, dir){
	with control{
		var _pos = ia_saltar_cruces(a, b, (dir + 6) mod 6), e = null_edificio
		if _pos[0] < 0 or _pos[1] < 0 or _pos[0] >= xsize or _pos[1] >= ysize or not edificio_bool[# _pos[0], _pos[1]]
			return true
		e = edificio_id[# _pos[0], _pos[1]]
		return ((not edificio_receptor[e.index] or (e.index = id_bomba_hidraulica and not e.mode)) and not edificio_emisor[e.index]) or (tag_edificio_cinta_reforzada[e.index] and (e.dir mod 3) != ((dir + 6) mod 3))
	}
}
