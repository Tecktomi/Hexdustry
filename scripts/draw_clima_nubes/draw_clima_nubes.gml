function draw_clima_nubes(){
	with control{
		var a = 2 * irandom_range(50, 99)
		draw_set_alpha(0.03 * clima_step)
		clima_array[a] = irandom(room_width)
		clima_array[a + 1] = irandom(room_height)
		clima_array[a + 2] = irandom_range(100, 200)
		for(a = 100; a < 199; a += 3){
			clima_array[a] -= 4
			draw_circle(clima_array[a], clima_array[a + 1], clima_array[a + 2], false)
		}
		draw_set_alpha(0.3 * clima_step)
	}
}
