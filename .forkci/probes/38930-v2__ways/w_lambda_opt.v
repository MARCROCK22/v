module main

fn w_lambda_opt_run(f fn () ?string) ?string {
	_ = f()
	return f()
}

fn w_lambda_opt_f(round int) ?string {
	v := ?string('r${round}')
	return w_lambda_opt_run(|| v)
}

fn case_w_lambda_opt(round int) {
	got := w_lambda_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
