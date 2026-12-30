module main

fn w_outer_plit_f(v string, round int) string {
	mut res := ''
	if round >= 0 {
		cb := fn [v] () string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_plit(round int) {
	src := 'r0'
	got := w_outer_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
