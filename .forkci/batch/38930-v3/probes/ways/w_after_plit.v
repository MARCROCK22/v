module main

fn w_after_plit_f(v string, round int) string {
	if round >= 0 {
		cb := fn [v] () string {
			return v
		}
		_ = cb()
	}
	check(v == 'r0', 1)
	return v
}

fn case_w_after_plit(round int) {
	src := 'r0'
	got := w_after_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
