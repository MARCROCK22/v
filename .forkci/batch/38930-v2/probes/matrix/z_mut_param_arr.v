module main

fn z_mut_param_arr_use(mut v []string) {
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v[0].len
		}
		check(cb() == 2, 1)
	}
}

fn case_z_mut_param_arr(round int) {
	mut v := ['a${round}']
	z_mut_param_arr_use(mut v)
	check(v.len == 1 && v[0] == 'a${round}', 1)
}
