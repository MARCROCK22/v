module main

fn w_many_parrint_f(v []int, round int) []int {
	mut out := []int{}
	cb := fn [v] (mut l []int) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_many_parrint(round int) {
	src := [round, 2]
	got := w_many_parrint_f(src, round)
	check(got.len == 4 && got[0] == round, 2)
}
