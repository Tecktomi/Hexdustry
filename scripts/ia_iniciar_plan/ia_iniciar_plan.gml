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
			cands : array_create(0, [0, null_plantilla, 0, 0, 0, 0]),
			prueba : {paso : -1, activa : false},
			central : undefined,
			sitios : [array_create(0, null_sitio), array_create(0, null_sitio), array_create(0, null_sitio)],
			pos : 0,
			cola : ia_build_queue,
			version : ia_red_version,
			recuerdos : array_length(ia_fallos_horno)}
		ia_build_queue = array_create(0, array_create(0, 0))
		return true
	}
}
