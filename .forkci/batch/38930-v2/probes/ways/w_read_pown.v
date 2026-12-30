module main

fn w_read_pown_read(x string, round int) bool {
	return x == 'r${round}'
}

fn w_read_pown_f(v string, round int) bool {
	cb := fn [v, round] () bool {
		return w_read_pown_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_read_pown_f(src, round)
	check(got, 2)
	check(src == 'r${round}', 3)
}
