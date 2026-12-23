function ia_probar_candidatos(_cands, _obra, _tiles_usados){
	for(var i = 0; i < array_length(_cands); i++)
		if ia_probar_candidato(_cands[i], _obra, _tiles_usados)
			return true
	return false
}
