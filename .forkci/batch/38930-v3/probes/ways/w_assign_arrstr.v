module main

struct HAssignArrstr {
mut:
	val []string
}

fn w_assign_arrstr_f(round int) HAssignArrstr {
	v := ['r${round}', 'b']
	mut h := HAssignArrstr{}
	cb := fn [v] (mut h HAssignArrstr) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_arrstr(round int) {
	got := w_assign_arrstr_f(round)
	check(got.val == ['r${round}', 'b'], 2)
}
