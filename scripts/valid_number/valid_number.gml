function valid_number(val){
	return is_real(val) and not is_nan(val) and not is_infinity(val)
}