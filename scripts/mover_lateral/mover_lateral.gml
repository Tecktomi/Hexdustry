function mover_lateral(edificio, out){
	with control{
		var a = 0, b = 0, temp_edificio = null_edificio
		for(a = 0; a < 2; a++){
			b = (edificio.output_index = 0) ? a : 1 - a
			temp_edificio = mover_vecino(edificio, out, (edificio.dir + 1 + b * 4) mod 6)
			if temp_edificio != null_edificio{
				edificio.output_index = 1 - b
				return temp_edificio
			}
		}
		return null_edificio
	}
}
