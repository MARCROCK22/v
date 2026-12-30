module main

fn w_grow_parrint_f(v []int, round int) [][]int {
	mut out := [][]int{}
	cb := fn [v] (mut l [][]int) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_grow_parrint(round int) {
	src := [round, 2]
	got := w_grow_parrint_f(src, round)
	check(got[0] == [round, 2], 2)
	check(got[1] == [round, 2], 2)
}
