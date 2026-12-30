module main

fn w_outer_pown_f(v string, round int) string {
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

fn case_w_outer_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_outer_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
