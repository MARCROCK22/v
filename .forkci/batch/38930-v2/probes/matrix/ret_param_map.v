module main

fn ret_param_map_f(v map[string]int) map[string]int {
	cb := fn [v] () map[string]int {
		return v
	}
	return cb()
}

fn case_ret_param_map(round int) {
	src := {
		'a': 1
	}
	got := ret_param_map_f(src)
	check(got['a'] == 1, 1)
	check(src.len > 0, 2)
}
