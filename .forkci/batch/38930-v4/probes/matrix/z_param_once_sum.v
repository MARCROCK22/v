module main

fn z_param_once_sum_use(v Value) {
	cb := fn [v] () int {
		return (v as string).len
	}
	check(cb() == 2, 1)
}

fn case_z_param_once_sum(round int) {
	v := Value('s${round}')
	z_param_once_sum_use(v)
}
