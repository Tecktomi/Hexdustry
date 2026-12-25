function ia_iniciar_plan(r, _obra, _ma, _mb, _tiles_usados){
	with control{
		ds_grid_copy(ia_tiles_plan, _tiles_usados)
		ia_plan = {
			receta : r,
			obra : _obra,
			ma : _ma,
			mb : _mb,
			fase : IA_FASE_BUSCAR,
			sitio : false,
			cands : [],
			prueba : {paso : -1, activa : false},
			central : undefined,
			pos : 0,
			cola : ia_build_queue,
			version : ia_red_version,
			recuerdos : array_length(ia_fallos_horno)}
		ia_build_queue = []
		return true
	}
}
