module main

fn w_elem_pown_f(v string, round int) []string {
	mut out := []string{}
	cb := fn [v] () string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_elem_pown_f(src, round)
	check(got[0] == 'r${round}', 2)
	check(got[1] == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
