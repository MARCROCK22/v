module main

fn w_outer_lit_f(round int) string {
	mut res := ''
	if round >= 0 {
		v := 'r0'
		cb := fn [v] () string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_lit(round int) {
	got := w_outer_lit_f(round)
	check(got == 'r0', 2)
}
