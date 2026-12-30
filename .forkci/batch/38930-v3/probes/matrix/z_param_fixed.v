module main

fn z_param_fixed_use(v [2]string) {
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v[1].len
		}
		check(cb() == 2, 1)
	}
}

fn case_z_param_fixed(round int) {
	v := ['a${round}', 'b${round}']!
	z_param_fixed_use(v)
}
