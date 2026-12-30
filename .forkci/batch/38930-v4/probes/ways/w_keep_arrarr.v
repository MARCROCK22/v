module main

fn w_keep_arrarr_keep(mut l [][][]string, x [][]string) {
	l << x
}

fn w_keep_arrarr_f(round int) [][][]string {
	v := [['r${round}']]
	mut out := [][][]string{}
	cb := fn [v] (mut l [][][]string) {
		w_keep_arrarr_keep(mut l, v)
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_keep_arrarr(round int) {
	got := w_keep_arrarr_f(round)
	check(got[0] == [['r${round}']], 2)
	check(got[1] == [['r${round}']], 2)
}
