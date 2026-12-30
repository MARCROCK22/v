module main

fn w_now_plit_f(v string, round int) []string {
	mut out := []string{}
	for _ in 0 .. 2 {
		out << fn [v] () string {
			return v
		}()
	}
	return out
}

fn case_w_now_plit(round int) {
	src := 'r0'
	got := w_now_plit_f(src, round)
	check(got[0] == 'r0', 2)
	check(got[1] == 'r0', 2)
	check(src == 'r0', 3)
}
