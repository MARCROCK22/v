module main

fn w_lambda_dyn_run(f fn () string) string {
	_ = f()
	return f()
}

fn w_lambda_dyn_f(round int) string {
	v := 'r${round}'
	return w_lambda_dyn_run(|| v)
}

fn case_w_lambda_dyn(round int) {
	got := w_lambda_dyn_f(round)
	check(got == 'r${round}', 2)
}
