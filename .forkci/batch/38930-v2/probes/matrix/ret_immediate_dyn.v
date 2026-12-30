module main

fn ret_immediate_dyn_f(round int) string {
	text := 'r${round}'
	return fn [text] () string {
		return text
	}()
}

fn case_ret_immediate_dyn(round int) {
	got := ret_immediate_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
