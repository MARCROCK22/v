module main

fn w_lambda_pmap_run(f fn () map[string]string) map[string]string {
	_ = f()
	return f()
}

fn w_lambda_pmap_f(v map[string]string, round int) map[string]string {
	return w_lambda_pmap_run(|| v)
}

fn case_w_lambda_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_lambda_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
