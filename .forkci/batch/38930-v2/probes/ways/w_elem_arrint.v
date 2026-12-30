module main

fn w_elem_arrint_f(round int) [][]int {
	v := [round, 2]
	mut out := [][]int{}
	cb := fn [v] () []int {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_arrint(round int) {
	got := w_elem_arrint_f(round)
	check(got[0] == [round, 2], 2)
	check(got[1] == [round, 2], 2)
}
