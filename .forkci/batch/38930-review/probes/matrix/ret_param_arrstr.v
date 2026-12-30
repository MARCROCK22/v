module main

fn ret_param_arrstr_f(v []string) []string {
	cb := fn [v] () []string {
		return v
	}
	return cb()
}

fn case_ret_param_arrstr(round int) {
	src := ['a', 'b']
	got := ret_param_arrstr_f(src)
	check(got.len == 2 && got[1] == 'b', 1)
	check(src.len > 0, 2)
}
