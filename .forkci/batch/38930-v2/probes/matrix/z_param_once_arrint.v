module main

fn z_param_once_arrint_use(v []int) {
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 2, 1)
}

fn case_z_param_once_arrint(round int) {
	v := [round, 2]
	z_param_once_arrint_use(v)
}
