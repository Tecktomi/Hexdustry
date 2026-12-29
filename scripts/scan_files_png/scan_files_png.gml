function scan_files_png(carpeta, extension, sprites_previos){
	var a = 0, temp_text = ""
	var archivos = array_create(0, ""), sprites = array_create(0, 0)
	for(a = array_length(sprites_previos) - 1; a >= 0; a--)
		if sprites_previos[a] != spr_null_image
			sprite_delete(sprites_previos[a])
	archivos = scan_files($"{carpeta}/*{extension}", fa_none)
	sprites = array_create(array_length(archivos), spr_null_image)
	for(a = array_length(archivos) - 1; a >= 0; a--){
		temp_text = $"{carpeta}/{file_format(archivos[a])}.png"
		if file_exists(temp_text)
			sprites[a] = sprite_add(temp_text, 1, false, false, 0, 0)
	}
	return {archivos : archivos, sprites : sprites}
}