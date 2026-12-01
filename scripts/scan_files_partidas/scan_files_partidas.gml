function scan_files_partidas(){
	with control{
		var _scan = scan_files_png("Saves", ".save", partidas_png)
		partidas = _scan.archivos
		partidas_png = _scan.sprites
	}
}