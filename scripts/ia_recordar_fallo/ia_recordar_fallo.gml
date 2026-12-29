function ia_recordar_fallo(){
	var i = 0
	with control
		for(i = 1; i >= 0; i--)
			if array_length(ia_plan_fuentes[i]) > 0 and (ia_plan_culpa != 1 - i or array_length(ia_plan_fuentes[1 - i]) = 0)
				array_push(ia_fallos_horno, ia_plan_fuentes[i][0], ia_plan_fuentes[i][1], ia_plan_fuentes[i][2])
}
