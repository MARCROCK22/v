module main

fn w_read_arrint_read(x []int, round int) bool {
	return x == [round, 2]
}

fn w_read_arrint_f(round int) bool {
	v := [round, 2]
	cb := fn [v, round] () bool {
		return w_read_arrint_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_arrint(round int) {
	got := w_read_arrint_f(round)
	check(got, 2)
}
