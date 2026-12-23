function paso_azar(_pos){
	with control{
		var c = irandom(5), a, b, m
		repeat(2){
			m = _pos[1] & 1
			a = _pos[0] + DESFACE_A[m, c]
			b = _pos[1] + DESFACE_B[m, c]
			if a < 0 or b < 0 or a >= xsize or b >= ysize{
				c = (c + 3) mod 6
				a = _pos[0] + DESFACE_A[m, c]
				b = _pos[1] + DESFACE_B[m, c]
			}
			_pos[@ 0] = a
			_pos[@ 1] = b
		}
	}
}
