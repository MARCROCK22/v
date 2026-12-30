module main

fn case_v_option_reassigned(round int) {
	mut maybe := ?string('r${round}')
	cb := fn [maybe] () string {
		return 'c' + (maybe or { 'none' })
	}
	maybe = 'zz${round}'
	check(cb() == 'cr${round}', 1)
	check((maybe or { '' }) == 'zz${round}', 2)
}
