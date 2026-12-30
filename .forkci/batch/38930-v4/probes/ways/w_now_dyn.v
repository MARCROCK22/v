module main

fn w_now_dyn_f(round int) []string {
	v := 'r${round}'
	mut out := []string{}
	for _ in 0 .. 2 {
		out << fn [v] () string {
			return v
		}()
	}
	return out
}

fn case_w_now_dyn(round int) {
	got := w_now_dyn_f(round)
	check(got[0] == 'r${round}', 2)
	check(got[1] == 'r${round}', 2)
}
