module main

fn w_loop_dyn_f(round int) string {
	v := 'r${round}'
	mut res := ''
	for _ in 0 .. 3 {
		cb := fn [v] () string {
			return v
		}
		res = cb()
		check(res == 'r${round}', 1)
	}
	return res
}

fn case_w_loop_dyn(round int) {
	got := w_loop_dyn_f(round)
	check(got == 'r${round}', 2)
}
