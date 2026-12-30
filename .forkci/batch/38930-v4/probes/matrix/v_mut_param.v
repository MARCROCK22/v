module main

fn v_mut_param_use(mut text string, round int) {
	cb := fn [text] () string {
		return 'c' + text
	}
	text = 'zz${round}'
	check(cb() == 'cr${round}', 1)
}

fn case_v_mut_param(round int) {
	mut text := 'r${round}'
	v_mut_param_use(mut text, round)
	check(text == 'zz${round}', 2)
}
