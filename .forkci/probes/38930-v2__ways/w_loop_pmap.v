module main

fn w_loop_pmap_f(v map[string]string, round int) map[string]string {
	mut res := map[string]string{}
	for _ in 0 .. 3 {
		cb := fn [v] () map[string]string {
			return v
		}
		res = cb()
		check(res['a'] == 'r${round}', 1)
	}
	return res
}

fn case_w_loop_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_loop_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
