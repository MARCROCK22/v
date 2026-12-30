module main

fn w_read_plit_read(x string, round int) bool {
	return x == 'r0'
}

fn w_read_plit_f(v string, round int) bool {
	cb := fn [v, round] () bool {
		return w_read_plit_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_plit(round int) {
	src := 'r0'
	got := w_read_plit_f(src, round)
	check(got, 2)
	check(src == 'r0', 3)
}
