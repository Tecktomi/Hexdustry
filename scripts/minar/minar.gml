function minar(a, b){
	with control{
		var len = 0, aa = 0, bb = 0, c = 0, temp_beta = null_beta
		if --ore_amount[# a, b] = 50
			update_background(a, b)
		else if ore_amount[# a, b] <= 0{
			update_background(a, b)
			ore[# a, b] = -1
			temp_beta = beta_grid[# a, b]
			len = array_length(temp_beta.terrenos)
			for(c = 0; c < len; c += 2){
				aa = temp_beta.terrenos[c]
				bb = temp_beta.terrenos[c + 1]
				if aa = a and bb = b{
					swap_pop(temp_beta.terrenos, c + 1)
					swap_pop(temp_beta.terrenos, c)
					break
				}
			}
			return true
		}
		return false
	}
}