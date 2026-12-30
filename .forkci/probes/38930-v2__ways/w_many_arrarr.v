module main

fn w_many_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	mut out := [][]string{}
	cb := fn [v] (mut l [][]string) {
		l << v
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_many_arrarr(round int) {
	got := w_many_arrarr_f(round)
	check(got.len == 2 && got[0] == ['r${round}'], 2)
}
