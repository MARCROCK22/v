module main

fn v_param_outlives_make(text string) fn () string {
	return fn [text] () string {
		return 'c' + text
	}
}

fn case_v_param_outlives(round int) {
	cb := v_param_outlives_make('p${round}')
	check(cb() == 'cp${round}', 1)
	check(cb() == 'cp${round}', 2)
}
