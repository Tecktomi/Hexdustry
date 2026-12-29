function ia_contacto_ajeno(a, b, _rss, _tiles_usados, _salvo = -1){
	with control{
		var i = 0, r = 0
		for(i = 0; i < 6; i++){
			r = ia_emisor(a, b, i, _tiles_usados)
			if r >= 0 and r != _rss and i != _salvo
				return true
		}
		return false
	}
}
