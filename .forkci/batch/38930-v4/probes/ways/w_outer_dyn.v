module main

fn w_outer_dyn_f(round int) string {
	mut res := ''
	if round >= 0 {
		v := 'r${round}'
		cb := fn [v] () string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_dyn(round int) {
	got := w_outer_dyn_f(round)
	check(got == 'r${round}', 2)
}
