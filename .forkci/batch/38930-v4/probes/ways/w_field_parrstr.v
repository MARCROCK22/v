module main

struct HFieldParrstr {
mut:
	val []string
}

fn w_field_parrstr_f(v []string, round int) HFieldParrstr {
	cb := fn [v] () HFieldParrstr {
		return HFieldParrstr{
			val: v
		}
	}
	first := cb()
	check(first.val == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_field_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_field_parrstr_f(src, round)
	check(got.val == ['r${round}', 'b'], 2)
}
