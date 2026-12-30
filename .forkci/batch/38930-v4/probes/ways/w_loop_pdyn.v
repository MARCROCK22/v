module main

fn w_loop_pdyn_f(v string, round int) string {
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

fn case_w_loop_pdyn(round int) {
	src := 'r${round}'
	got := w_loop_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
