module main

fn ret_param_arrint_f(v []int) []int {
	cb := fn [v] () []int {
		return v
	}
	return cb()
}

fn case_ret_param_arrint(round int) {
	src := [1, 2]
	got := ret_param_arrint_f(src)
	check(got.len == 2 && got[1] == 2, 1)
	check(src.len > 0, 2)
}
