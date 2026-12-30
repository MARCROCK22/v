module main

fn ret_passed_dyn_keep(f fn () string) Item {
	return Item{
		name: f()
	}
}

fn ret_passed_dyn_f(round int) string {
	text := 'r${round}'
	item := ret_passed_dyn_keep(fn [text] () string {
		return text
	})
	return item.name
}

fn case_ret_passed_dyn(round int) {
	got := ret_passed_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
