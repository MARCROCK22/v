module main

fn w_now_parrstr_f(v []string, round int) [][]string {
	mut out := [][]string{}
	for _ in 0 .. 2 {
		out << fn [v] () []string {
			return v
		}()
	}
	return out
}

fn case_w_now_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_now_parrstr_f(src, round)
	check(got[0] == ['r${round}', 'b'], 2)
	check(got[1] == ['r${round}', 'b'], 2)
}
