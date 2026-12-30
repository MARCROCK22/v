module main

fn z_param_once_option_use(v ?string) {
	cb := fn [v] () int {
		return (v or { "" }).len
	}
	check(cb() == 2, 1)
}

fn case_z_param_once_option(round int) {
	v := ?string('o${round}')
	z_param_once_option_use(v)
}
