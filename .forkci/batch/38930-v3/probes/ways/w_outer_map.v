module main

fn w_outer_map_f(round int) map[string]string {
	mut res := map[string]string{}
	if round >= 0 {
		v := {'a': 'r${round}'}
		cb := fn [v] () map[string]string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_map(round int) {
	got := w_outer_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
