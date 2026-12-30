module main

fn ret_structcap_lit_f(round int) string {
	item := Item{
		name: 'r0'
	}
	cb := fn [item] () string {
		return item.name
	}
	return cb()
}

fn case_ret_structcap_lit(round int) {
	got := ret_structcap_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
