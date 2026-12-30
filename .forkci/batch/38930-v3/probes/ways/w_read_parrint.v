module main

fn w_read_parrint_read(x []int, round int) bool {
	return x == [round, 2]
}

fn w_read_parrint_f(v []int, round int) bool {
	cb := fn [v, round] () bool {
		return w_read_parrint_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_parrint(round int) {
	src := [round, 2]
	got := w_read_parrint_f(src, round)
	check(got, 2)
}
