module main

fn ctl_param_lit_f(text string) string {
	return text
}

fn case_ctl_param_lit(round int) {
	got := ctl_param_lit_f('r0')
	check(got == 'r0', 1)
}
