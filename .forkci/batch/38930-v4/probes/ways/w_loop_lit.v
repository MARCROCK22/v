module main

fn w_loop_lit_f(round int) string {
	v := 'r0'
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

fn case_w_loop_lit(round int) {
	got := w_loop_lit_f(round)
	check(got == 'r0', 2)
}
