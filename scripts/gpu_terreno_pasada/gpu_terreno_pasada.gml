function gpu_terreno_pasada(_shader, _uniformes, _texturas = {}){
	with control{
		var _t = gpu_gen_t0
		gpu_pasada(_shader, gpu_gen_t0, gpu_gen_t1, xsize, ysize, _uniformes, _texturas)
		gpu_gen_t0 = gpu_gen_t1
		gpu_gen_t1 = _t
	}
}