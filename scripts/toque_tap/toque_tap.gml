function toque_tap(){
	with control
		if toque_soltado and not toque_movido and not toque_ui{
			toque_soltado = false
			return true
		}
	return false
}