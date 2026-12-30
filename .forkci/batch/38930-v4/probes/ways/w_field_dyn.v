module main

struct HFieldDyn {
mut:
	val string
}

fn w_field_dyn_f(round int) HFieldDyn {
	v := 'r${round}'
	cb := fn [v] () HFieldDyn {
		return HFieldDyn{
			val: v
		}
	}
	first := cb()
	check(first.val == 'r${round}', 1)
	return cb()
}

fn case_w_field_dyn(round int) {
	got := w_field_dyn_f(round)
	check(got.val == 'r${round}', 2)
}
