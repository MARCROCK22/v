module main

struct HFieldArrstr {
mut:
	val []string
}

fn w_field_arrstr_f(round int) HFieldArrstr {
	v := ['r${round}', 'b']
	cb := fn [v] () HFieldArrstr {
		return HFieldArrstr{
			val: v
		}
	}
	first := cb()
	check(first.val == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_field_arrstr(round int) {
	got := w_field_arrstr_f(round)
	check(got.val == ['r${round}', 'b'], 2)
}
