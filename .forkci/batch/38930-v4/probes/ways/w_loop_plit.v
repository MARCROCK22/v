module main

fn w_loop_plit_f(v string, round int) string {
	mut res := ''
	for _ in 0 .. 3 {
		cb := fn [v] () string {
			return v
		}
		res = cb()
		check(res == 'r0', 1)
	}
	return res
}

fn case_w_loop_plit(round int) {
	src := 'r0'
	got := w_loop_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
