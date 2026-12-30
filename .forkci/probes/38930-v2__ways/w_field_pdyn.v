module main

struct HFieldPdyn {
mut:
	val string
}

fn w_field_pdyn_f(v string, round int) HFieldPdyn {
	cb := fn [v] () HFieldPdyn {
		return HFieldPdyn{
			val: v
		}
	}
	first := cb()
	check(first.val == 'r${round}', 1)
	return cb()
}

fn case_w_field_pdyn(round int) {
	src := 'r${round}'
	got := w_field_pdyn_f(src, round)
	check(got.val == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
