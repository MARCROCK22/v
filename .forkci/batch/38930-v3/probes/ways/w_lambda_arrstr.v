module main

fn w_lambda_arrstr_run(f fn () []string) []string {
	_ = f()
	return f()
}

fn w_lambda_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	return w_lambda_arrstr_run(|| v)
}

fn case_w_lambda_arrstr(round int) {
	got := w_lambda_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
