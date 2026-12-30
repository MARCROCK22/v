module main

fn w_outer_pdyn_f(v string, round int) string {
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

fn case_w_outer_pdyn(round int) {
	src := 'r${round}'
	got := w_outer_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
