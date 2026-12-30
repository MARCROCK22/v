module main

struct HFieldOwn {
mut:
	val string
}

fn w_field_own_f(round int) HFieldOwn {
	v := 'r${round}'.to_owned()
	cb := fn [v] () HFieldOwn {
		return HFieldOwn{
			val: v
		}
	}
	first := cb()
	check(first.val == 'r${round}', 1)
	return cb()
}

fn case_w_field_own(round int) {
	got := w_field_own_f(round)
	check(got.val == 'r${round}', 2)
}
