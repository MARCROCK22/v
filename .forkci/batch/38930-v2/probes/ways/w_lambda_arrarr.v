module main

fn w_lambda_arrarr_run(f fn () [][]string) [][]string {
	_ = f()
	return f()
}

fn w_lambda_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	return w_lambda_arrarr_run(|| v)
}

fn case_w_lambda_arrarr(round int) {
	got := w_lambda_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
