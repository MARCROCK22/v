module main

fn ret_mapset_dyn_m(round int) map[string]string {
	mut m := map[string]string{}
	text := 'r${round}'
	cb := fn [text] () string {
		return text
	}
	m['a'] = cb()
	return m
}

fn ret_mapset_dyn_f(round int) string {
	m := ret_mapset_dyn_m(round)
	return m['a'] or { '' }
}

fn case_ret_mapset_dyn(round int) {
	got := ret_mapset_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
