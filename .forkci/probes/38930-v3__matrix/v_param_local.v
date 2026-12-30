module main

fn v_param_local_make(text string) fn () string {
	return fn [text] () string {
		return 'c' + text
	}
}

fn case_v_param_local(round int) {
	mut text := 'p${round}'
	cb := v_param_local_make(text)
	check(text == 'p${round}', 1)
	check(cb() == 'cp${round}', 2)
}
