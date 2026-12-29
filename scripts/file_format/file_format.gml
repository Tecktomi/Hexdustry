function file_format(file){
	var _barra = string_last_pos("/", file)
	var _punto = 0
	if _barra > 0
		file = string_delete(file, 1, _barra)
	_punto = string_last_pos(".", file)
	if _punto > 0
		file = string_copy(file, 1, _punto - 1)
	return file
}