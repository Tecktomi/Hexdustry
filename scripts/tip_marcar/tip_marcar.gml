function tip_marcar(_tip){
	with control{
		tip_visto[_tip] = true
		tip_pendientes--
		array_push(consejos_orden, CONSEJOS_FIJOS + _tip)
		save_setting("Tips", string(_tip), true)
	}
}
