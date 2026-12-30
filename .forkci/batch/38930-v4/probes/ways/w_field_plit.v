module main

struct HFieldPlit {
mut:
	val string
}

fn w_field_plit_f(v string, round int) HFieldPlit {
	cb := fn [v] () HFieldPlit {
		return HFieldPlit{
			val: v
		}
	}
	first := cb()
	check(first.val == 'r0', 1)
	return cb()
}

fn case_w_field_plit(round int) {
	src := 'r0'
	got := w_field_plit_f(src, round)
	check(got.val == 'r0', 2)
	check(src == 'r0', 3)
}
