module main

fn w_lambda_map_run(f fn () map[string]string) map[string]string {
	_ = f()
	return f()
}

fn w_lambda_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	return w_lambda_map_run(|| v)
}

fn case_w_lambda_map(round int) {
	got := w_lambda_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
