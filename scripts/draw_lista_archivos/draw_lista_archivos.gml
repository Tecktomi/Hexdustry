function draw_lista_archivos(carpeta, extension, archivos, sprites){
	with control{
		var a = 0, temp_text = "", xpos = 120, ypos = 200, out = -1
		draw_set_valign(fa_bottom)
		for(a = 0; a < array_length(archivos); a++){
			temp_text = file_format(archivos[a])
			if draw_sprite_boton(sprites[a],, xpos, ypos, 96, 96, 1)
				out = a
			if draw_sprite_boton(spr_basura,, xpos - 10, ypos - 30,,, 1){
				file_delete($"{carpeta}/{temp_text}{extension}")
				file_delete($"{carpeta}/{temp_text}.png")
				file_delete($"{carpeta}/{temp_text}.lang")
				if sprites[a] != spr_null_image
					sprite_delete(sprites[a])
				array_delete(archivos, a, 1)
				array_delete(sprites, a, 1)
				a--
				continue
			}
			draw_text(xpos + 20, ypos, text_wrap(temp_text, 100))
			xpos += 120
			if (a mod 9) = 8{
				xpos = 120
				ypos += 150
			}
		}
		draw_set_valign(fa_top)
		if array_length(archivos) = 0{
			draw_set_halign(fa_center)
			draw_text(room_width / 2, 200, L.menu_sin_archivos)
			draw_set_halign(fa_left)
		}
		return out
	}
}
