module main

fn w_many_arrint_f(round int) []int {
	v := [round, 2]
	mut out := []int{}
	cb := fn [v] (mut l []int) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_many_arrint(round int) {
	got := w_many_arrint_f(round)
	check(got.len == 4 && got[0] == round, 2)
}
