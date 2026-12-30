module main

fn z_param_struct_use(v Item) {
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.name.len
		}
		check(cb() == 2, 1)
	}
}

fn case_z_param_struct(round int) {
	v := Item{'n${round}', []}
	z_param_struct_use(v)
}
