module main

fn ret_pushed_dyn_l(round int) []string {
	mut out := []string{}
	for _ in 0 .. 2 {
		text := 'r${round}'
		cb := fn [text] () string {
			return text
		}
		out << cb()
	}
	return out
}

fn ret_pushed_dyn_f(round int) string {
	l := ret_pushed_dyn_l(round)
	return l[1]
}

fn case_ret_pushed_dyn(round int) {
	got := ret_pushed_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
