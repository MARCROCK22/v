module main

fn w_now_parrint_f(v []int, round int) [][]int {
	mut out := [][]int{}
	for _ in 0 .. 2 {
		out << fn [v] () []int {
			return v
		}()
	}
	return out
}

fn case_w_now_parrint(round int) {
	src := [round, 2]
	got := w_now_parrint_f(src, round)
	check(got[0] == [round, 2], 2)
	check(got[1] == [round, 2], 2)
}
