module main

struct HFieldParrint {
mut:
	val []int
}

fn w_field_parrint_f(v []int, round int) HFieldParrint {
	cb := fn [v] () HFieldParrint {
		return HFieldParrint{
			val: v
		}
	}
	first := cb()
	check(first.val == [round, 2], 1)
	return cb()
}

fn case_w_field_parrint(round int) {
	src := [round, 2]
	got := w_field_parrint_f(src, round)
	check(got.val == [round, 2], 2)
}
