module main

fn w_elem_arrarr_f(round int) [][][]string {
	v := [['r${round}']]
	mut out := [][][]string{}
	cb := fn [v] () [][]string {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_arrarr(round int) {
	got := w_elem_arrarr_f(round)
	check(got[0] == [['r${round}']], 2)
	check(got[1] == [['r${round}']], 2)
}
