module main

struct HAssignParrstr {
mut:
	val []string
}

fn w_assign_parrstr_f(v []string, round int) HAssignParrstr {
	mut h := HAssignParrstr{}
	cb := fn [v] (mut h HAssignParrstr) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_assign_parrstr_f(src, round)
	check(got.val == ['r${round}', 'b'], 2)
}
