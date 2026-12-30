module main

struct HAssignOpt {
mut:
	val ?string
}

fn w_assign_opt_f(round int) HAssignOpt {
	v := ?string('r${round}')
	mut h := HAssignOpt{}
	cb := fn [v] (mut h HAssignOpt) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_opt(round int) {
	got := w_assign_opt_f(round)
	check((got.val or { '' }) == 'r${round}', 2)
}
