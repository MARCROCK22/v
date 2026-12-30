module main

fn w_lambda_parrstr_run(f fn () []string) []string {
	_ = f()
	return f()
}

fn w_lambda_parrstr_f(v []string, round int) []string {
	return w_lambda_parrstr_run(|| v)
}

fn case_w_lambda_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_lambda_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
