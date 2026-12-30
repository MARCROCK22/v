module main

fn ret_mapset_lit_m(round int) map[string]string {
	mut m := map[string]string{}
	text := 'r0'
	cb := fn [text] () string {
		return text
	}
	m['a'] = cb()
	return m
}

fn ret_mapset_lit_f(round int) string {
	m := ret_mapset_lit_m(round)
	return m['a'] or { '' }
}

fn case_ret_mapset_lit(round int) {
	got := ret_mapset_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
