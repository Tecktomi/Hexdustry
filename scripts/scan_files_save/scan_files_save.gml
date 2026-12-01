function scan_files_save(){
	with control{
		var _scan = scan_files_png("Scenarios", ".txt", save_files_png)
		save_files = _scan.archivos
		save_files_png = _scan.sprites
	}
}