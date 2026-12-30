module main

struct HFieldPmap {
mut:
	val map[string]string
}

fn w_field_pmap_f(v map[string]string, round int) HFieldPmap {
	cb := fn [v] () HFieldPmap {
		return HFieldPmap{
			val: v
		}
	}
	first := cb()
	check(first.val['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_field_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_field_pmap_f(src, round)
	check(got.val['a'] == 'r${round}', 2)
}
