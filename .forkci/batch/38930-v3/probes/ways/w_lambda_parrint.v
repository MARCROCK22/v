module main

fn w_lambda_parrint_run(f fn () []int) []int {
	_ = f()
	return f()
}

fn w_lambda_parrint_f(v []int, round int) []int {
	return w_lambda_parrint_run(|| v)
}

fn case_w_lambda_parrint(round int) {
	src := [round, 2]
	got := w_lambda_parrint_f(src, round)
	check(got == [round, 2], 2)
}
