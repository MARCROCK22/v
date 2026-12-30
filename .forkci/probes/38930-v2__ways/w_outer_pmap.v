module main

fn w_outer_pmap_f(v map[string]string, round int) map[string]string {
	mut res := map[string]string{}
	if round >= 0 {
		cb := fn [v] () map[string]string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_outer_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
