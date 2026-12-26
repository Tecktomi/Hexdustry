function mover_check_light(rss, target = control.null_edificio){
	with control{
		var index = target.index
		return (index = id_nucleo or ((target.carga_total < edificio_carga_max[index] and target.carga[rss] < target.carga_max[rss]) and
			not (tag_edificio_uranio[index] and tag_recurso_uranio[rss] and target.carga[idr_uranio_bruto] >= target.carga_max[idr_uranio_bruto]) and
			not (tag_edificio_piedra[index] and ((tag_recurso_piedra[rss] and target.carga[idr_piedra] >= target.carga_max[idr_piedra]) or (tag_recurso_arena[rss] and target.carga[idr_arena] >= target.carga_max[idr_arena])))))
	}
}