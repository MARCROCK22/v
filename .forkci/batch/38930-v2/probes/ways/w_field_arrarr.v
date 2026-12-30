module main

struct HFieldArrarr {
mut:
	val [][]string
}

fn w_field_arrarr_f(round int) HFieldArrarr {
	v := [['r${round}']]
	cb := fn [v] () HFieldArrarr {
		return HFieldArrarr{
			val: v
		}
	}
	first := cb()
	check(first.val == [['r${round}']], 1)
	return cb()
}

fn case_w_field_arrarr(round int) {
	got := w_field_arrarr_f(round)
	check(got.val == [['r${round}']], 2)
}
