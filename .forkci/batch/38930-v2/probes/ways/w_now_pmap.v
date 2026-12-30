module main

fn w_now_pmap_f(v map[string]string, round int) []map[string]string {
	mut out := []map[string]string{}
	for _ in 0 .. 2 {
		out << fn [v] () map[string]string {
			return v
		}()
	}
	return out
}

fn case_w_now_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_now_pmap_f(src, round)
	check(got[0]['a'] == 'r${round}', 2)
	check(got[1]['a'] == 'r${round}', 2)
}
