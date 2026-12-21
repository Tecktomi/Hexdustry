function edificio_centro(index, dir, a, b){
	with control{
		var temp_complex = abtoxy(a, b), center_x = temp_complex[0], center_y = temp_complex[1]
		if edificio_size[index] = 2.5{
			if dir = 0 or dir = 1
				center_x += 12
			else if dir = 3 or dir = 4
				center_x -= 12
			if dir = 0 or dir = 4
				center_y += TILE_HEIGHT / 4
			else if dir = 1 or dir = 3
				center_y -= TILE_HEIGHT / 4
			else if dir = 2
				center_y -= TILE_HEIGHT / 2
			else if dir = 5
				center_y += TILE_HEIGHT / 2
		}
		else if edificio_size[index] mod 2 = 0{
			if edificio_rotable[index]
				center_x += (dir mod 2 = 0) ? 8 : -8
			else
				center_x += dir = 0 ? 8 : -8
			center_y += TILE_HEIGHT / 2
		}
		return [center_x, center_y]
	}
}
