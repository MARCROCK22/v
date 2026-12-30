module main

struct HFieldLit {
mut:
	val string
}

fn w_field_lit_f(round int) HFieldLit {
	v := 'r0'
	cb := fn [v] () HFieldLit {
		return HFieldLit{
			val: v
		}
	}
	first := cb()
	check(first.val == 'r0', 1)
	return cb()
}

fn case_w_field_lit(round int) {
	got := w_field_lit_f(round)
	check(got.val == 'r0', 2)
}
