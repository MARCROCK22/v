module main

fn z_param_once_map_use(v map[string]string) {
	cb := fn [v] () int {
		return v['k'].len
	}
	check(cb() == 2, 1)
}

fn case_z_param_once_map(round int) {
	v := {'k': 'v${round}'}
	z_param_once_map_use(v)
}
