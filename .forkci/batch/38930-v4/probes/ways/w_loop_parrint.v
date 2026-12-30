module main

fn w_loop_parrint_f(v []int, round int) []int {
	mut res := []int{}
	for _ in 0 .. 3 {
		cb := fn [v] () []int {
			return v
		}
		res = cb()
		check(res == [round, 2], 1)
	}
	return res
}

fn case_w_loop_parrint(round int) {
	src := [round, 2]
	got := w_loop_parrint_f(src, round)
	check(got == [round, 2], 2)
}
