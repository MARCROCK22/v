module main

fn ctl_local_lit_f() string {
	text := 'r0'
	return text
}

fn case_ctl_local_lit(round int) {
	got := ctl_local_lit_f()
	check(got == 'r0', 1)
}
