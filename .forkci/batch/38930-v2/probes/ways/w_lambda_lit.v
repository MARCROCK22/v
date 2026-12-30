module main

fn w_lambda_lit_run(f fn () string) string {
	_ = f()
	return f()
}

fn w_lambda_lit_f(round int) string {
	v := 'r0'
	return w_lambda_lit_run(|| v)
}

fn case_w_lambda_lit(round int) {
	got := w_lambda_lit_f(round)
	check(got == 'r0', 2)
}
