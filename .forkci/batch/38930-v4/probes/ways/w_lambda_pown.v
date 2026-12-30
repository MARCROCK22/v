module main

fn w_lambda_pown_run(f fn () string) string {
	_ = f()
	return f()
}

fn w_lambda_pown_f(v string, round int) string {
	return w_lambda_pown_run(|| v)
}

fn case_w_lambda_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_lambda_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
