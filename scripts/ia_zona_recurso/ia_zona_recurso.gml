function ia_zona_recurso(_rss){
	with control{
		if _rss = idr_cobre
			return IA_ZONA_COBRE
		if _rss = idr_carbon
			return IA_ZONA_CARBON
		if _rss = idr_hierro
			return IA_ZONA_HIERRO
		return (_rss = idr_arena) ? IA_ZONA_ARENA : 0
	}
}
