module main

fn w_now_pdyn_f(v string, round int) []string {
	mut out := []string{}
	for _ in 0 .. 2 {
		out << fn [v] () string {
			return v
		}()
	}
	return out
}

fn case_w_now_pdyn(round int) {
	src := 'r${round}'
	got := w_now_pdyn_f(src, round)
	check(got[0] == 'r${round}', 2)
	check(got[1] == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
