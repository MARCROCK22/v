module main

fn z_param_once_struct_use(v Item) {
	cb := fn [v] () int {
		return v.name.len
	}
	check(cb() == 2, 1)
}

fn case_z_param_once_struct(round int) {
	v := Item{'n${round}', []}
	z_param_once_struct_use(v)
}
