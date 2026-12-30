module main

fn z_param_once_arr_use(v []string) {
	cb := fn [v] () int {
		return v[1].len
	}
	check(cb() == 2, 1)
}

fn case_z_param_once_arr(round int) {
	v := ['a${round}', 'b${round}']
	z_param_once_arr_use(v)
}
