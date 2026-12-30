module main

fn case_v_alias_reassigned(round int) {
	mut text := 'r${round}'
	other := text
	cb := fn [other] () string {
		return 'c' + other
	}
	text = 'zz${round}'
	check(cb() == 'cr${round}', 1)
	check(text == 'zz${round}', 2)
}
