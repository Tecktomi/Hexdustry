function gpu_olas(){
	with control{
		var _s = gpu_superficie(xsize, ysize, "olas")
		gpu_pasada(sh_gen_olas, gpu_gen_t0, _s, xsize, ysize, {u_liquido : gpu_gen_mascara_liquido, u_pared : gpu_gen_mascara_pared, u_agua_salada : idt_agua_salada})
		gpu_bajar(_s, [terreno_pared_index, pared_sombra])
	}
}