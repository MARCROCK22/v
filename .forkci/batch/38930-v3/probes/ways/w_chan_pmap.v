module main

fn w_chan_pmap_f(v map[string]string, round int) map[string]string {
	ch := chan map[string]string{cap: 2}
	if round >= 0 {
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

fn case_w_chan_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_chan_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
