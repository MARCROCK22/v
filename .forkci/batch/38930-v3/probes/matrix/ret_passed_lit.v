module main

fn ret_passed_lit_keep(f fn () string) Item {
	return Item{
		name: f()
	}
}

fn ret_passed_lit_f(round int) string {
	text := 'r0'
	item := ret_passed_lit_keep(fn [text] () string {
		return text
	})
	return item.name
}

fn case_ret_passed_lit(round int) {
	got := ret_passed_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
