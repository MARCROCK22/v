module main

fn ret_structcap_dyn_f(round int) string {
	item := Item{
		name: 'r${round}'
	}
	cb := fn [item] () string {
		return item.name
	}
	return cb()
}

fn case_ret_structcap_dyn(round int) {
	got := ret_structcap_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
