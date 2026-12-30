module main

struct HFieldOpt {
mut:
	val ?string
}

fn w_field_opt_f(round int) HFieldOpt {
	v := ?string('r${round}')
	cb := fn [v] () HFieldOpt {
		return HFieldOpt{
			val: v
		}
	}
	first := cb()
	check((first.val or { '' }) == 'r${round}', 1)
	return cb()
}

fn case_w_field_opt(round int) {
	got := w_field_opt_f(round)
	check((got.val or { '' }) == 'r${round}', 2)
}
