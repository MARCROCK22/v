module main

fn w_lambda_pdyn_run(f fn () string) string {
	_ = f()
	return f()
}

fn w_lambda_pdyn_f(v string, round int) string {
	return w_lambda_pdyn_run(|| v)
}

fn case_w_lambda_pdyn(round int) {
	src := 'r${round}'
	got := w_lambda_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
