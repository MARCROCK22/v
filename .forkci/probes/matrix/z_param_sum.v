module main

fn z_param_sum_use(v Value) {
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return (v as string).len
		}
		check(cb() == 2, 1)
	}
}

fn case_z_param_sum(round int) {
	v := Value('s${round}')
	z_param_sum_use(v)
}
