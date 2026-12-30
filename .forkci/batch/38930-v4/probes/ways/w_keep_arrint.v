module main

fn w_keep_arrint_keep(mut l [][]int, x []int) {
	l << x
}

fn w_keep_arrint_f(round int) [][]int {
	v := [round, 2]
	mut out := [][]int{}
	cb := fn [v] (mut l [][]int) {
		w_keep_arrint_keep(mut l, v)
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_keep_arrint(round int) {
	got := w_keep_arrint_f(round)
	check(got[0] == [round, 2], 2)
	check(got[1] == [round, 2], 2)
}
