module main

fn w_read_lit_read(x string, round int) bool {
	return x == 'r0'
}

fn w_read_lit_f(round int) bool {
	v := 'r0'
	cb := fn [v, round] () bool {
		return w_read_lit_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_lit(round int) {
	got := w_read_lit_f(round)
	check(got, 2)
}
