function repair_cancel(a, b, _repair_array){
	with control{
		var len = array_length(_repair_array)
		var i = 0
		for(i = 0; i < len; i += REPAIR_SIZE)
			if _repair_array[i] = a and _repair_array[i + 1] = b{
				array_delete(_repair_array, i, REPAIR_SIZE)
				return true
			}
		return false
	}
}