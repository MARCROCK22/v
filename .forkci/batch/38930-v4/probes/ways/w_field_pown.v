module main

struct HFieldPown {
mut:
	val string
}

fn w_field_pown_f(v string, round int) HFieldPown {
	cb := fn [v] () HFieldPown {
		return HFieldPown{
			val: v
		}
	}
	first := cb()
	check(first.val == 'r${round}', 1)
	return cb()
}

fn case_w_field_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_field_pown_f(src, round)
	check(got.val == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
