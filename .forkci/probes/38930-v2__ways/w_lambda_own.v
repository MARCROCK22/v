module main

fn w_lambda_own_run(f fn () string) string {
	_ = f()
	return f()
}

fn w_lambda_own_f(round int) string {
	v := 'r${round}'.to_owned()
	return w_lambda_own_run(|| v)
}

fn case_w_lambda_own(round int) {
	got := w_lambda_own_f(round)
	check(got == 'r${round}', 2)
}
