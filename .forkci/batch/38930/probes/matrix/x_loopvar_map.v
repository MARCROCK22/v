module main


fn case_x_loopvar_map(round int) {
	m := {
		'k${round}': 'v${round}'
	}
	for k, x in m {
		cb := fn [k, x] () int {
			return x.len + k.len
		}
		check(cb() == 4, 1)
	}
	check(m['k${round}'] == 'v${round}', 1)
}
