module main

fn w_now_lit_f(round int) []string {
	v := 'r0'
	mut out := []string{}
	for _ in 0 .. 2 {
		out << fn [v] () string {
			return v
		}()
	}
	return out
}

fn case_w_now_lit(round int) {
	got := w_now_lit_f(round)
	check(got[0] == 'r0', 2)
	check(got[1] == 'r0', 2)
}
