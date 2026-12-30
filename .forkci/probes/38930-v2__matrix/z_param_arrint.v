module main

fn z_param_arrint_use(v []int) {
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}

fn case_z_param_arrint(round int) {
	v := [round, 2]
	z_param_arrint_use(v)
}
