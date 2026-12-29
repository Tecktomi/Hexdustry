function nombre_archivo(texto, extension = ""){
	var len = 0, a = 0
	texto = string_trim(string(texto))
	if extension != "" and string_ends_with(texto, extension)
		texto = string_copy(texto, 1, string_length(texto) - string_length(extension))
	len = array_length(control.caracteres_invalidos)
	for(a = 0; a < len; a++)
		texto = string_replace_all(texto, control.caracteres_invalidos[a], "")
	return string_trim(texto)
}