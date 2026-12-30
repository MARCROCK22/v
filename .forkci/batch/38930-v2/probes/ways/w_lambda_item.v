module main

fn w_lambda_item_run(f fn () Item) Item {
	_ = f()
	return f()
}

fn w_lambda_item_f(round int) Item {
	v := Item{name: 'r${round}', tags: ['a']}
	return w_lambda_item_run(|| v)
}

fn case_w_lambda_item(round int) {
	got := w_lambda_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
