module main

fn w_outer_arrint_f(round int) []int {
	mut res := []int{}
	if round >= 0 {
		v := [round, 2]
		cb := fn [v] () []int {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_arrint(round int) {
	got := w_outer_arrint_f(round)
	check(got == [round, 2], 2)
}
