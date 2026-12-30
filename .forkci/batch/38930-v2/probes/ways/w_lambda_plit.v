module main

fn w_lambda_plit_run(f fn () string) string {
	_ = f()
	return f()
}

fn w_lambda_plit_f(v string, round int) string {
	return w_lambda_plit_run(|| v)
}

fn case_w_lambda_plit(round int) {
	src := 'r0'
	got := w_lambda_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
