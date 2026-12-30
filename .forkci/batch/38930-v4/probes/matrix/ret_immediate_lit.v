module main

fn ret_immediate_lit_f(round int) string {
	text := 'r0'
	return fn [text] () string {
		return text
	}()
}

fn case_ret_immediate_lit(round int) {
	got := ret_immediate_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
