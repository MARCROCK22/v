module main

fn ret_pushed_lit_l(round int) []string {
	mut out := []string{}
	for _ in 0 .. 2 {
		text := 'r0'
		cb := fn [text] () string {
			return text
		}
		out << cb()
	}
	return out
}

fn ret_pushed_lit_f(round int) string {
	l := ret_pushed_lit_l(round)
	return l[1]
}

fn case_ret_pushed_lit(round int) {
	got := ret_pushed_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
