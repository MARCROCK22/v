module main

struct HFieldArrint {
mut:
	val []int
}

fn w_field_arrint_f(round int) HFieldArrint {
	v := [round, 2]
	cb := fn [v] () HFieldArrint {
		return HFieldArrint{
			val: v
		}
	}
	first := cb()
	check(first.val == [round, 2], 1)
	return cb()
}

fn case_w_field_arrint(round int) {
	got := w_field_arrint_f(round)
	check(got.val == [round, 2], 2)
}
