module main

fn w_lambda_arrint_run(f fn () []int) []int {
	_ = f()
	return f()
}

fn w_lambda_arrint_f(round int) []int {
	v := [round, 2]
	return w_lambda_arrint_run(|| v)
}

fn case_w_lambda_arrint(round int) {
	got := w_lambda_arrint_f(round)
	check(got == [round, 2], 2)
}
