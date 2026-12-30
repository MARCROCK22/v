module main

fn w_elem_parrint_f(v []int, round int) [][]int {
	mut out := [][]int{}
	cb := fn [v] () []int {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_parrint(round int) {
	src := [round, 2]
	got := w_elem_parrint_f(src, round)
	check(got[0] == [round, 2], 2)
	check(got[1] == [round, 2], 2)
}
