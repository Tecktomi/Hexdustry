function ia_demanda_taladros(e, _rss, _producto, _enrutadores = IA_ENRUTADORES_MAX){
	with control{
		var v = 0, i
		if e.index = id_enrutador{
			var len_outputs = array_length(e.outputs)
			for(i = 0; i < len_outputs and _enrutadores > 0; i++)
				v += ia_demanda_taladros(ia_fin_linea(e.outputs[i]), _rss, _producto, _enrutadores - 1)
			return v
		}
		if _rss = idr_carbon and e != null_edificio
			v = 1 / recurso_combustion[idr_carbon]
		else if e.index = id_horno
			v = 2 / (edificio_proceso[id_horno] * (_producto = idr_acero ? 1.5 : 1))
		return v * edificio_proceso[id_taladro] / IA_TALADRO_RENDIMIENTO
	}
}
