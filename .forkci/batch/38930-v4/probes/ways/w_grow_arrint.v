module main

fn w_grow_arrint_f(round int) [][]int {
	v := [round, 2]
	mut out := [][]int{}
	cb := fn [v] (mut l [][]int) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_arrint(round int) {
	got := w_grow_arrint_f(round)
	check(got[0] == [round, 2], 2)
	check(got[1] == [round, 2], 2)
}
