module main

fn w_chan_map_f(round int) map[string]string {
	ch := chan map[string]string{cap: 2}
	if round >= 0 {
		v := {'a': 'r${round}'}
		cb := fn [v, ch] () {
			ch <- v
		}
		cb()
		cb()
	}
	first := <-ch
	check(first['a'] == 'r${round}', 1)
	second := <-ch
	return second
}

fn case_w_chan_map(round int) {
	got := w_chan_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
