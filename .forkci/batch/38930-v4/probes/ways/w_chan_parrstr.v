module main

fn w_chan_parrstr_f(v []string, round int) []string {
	ch := chan []string{cap: 2}
	if round >= 0 {
		cb := fn [v, ch] () {
			ch <- v
		}
		cb()
		cb()
	}
	first := <-ch
	check(first == ['r${round}', 'b'], 1)
	second := <-ch
	return second
}

fn case_w_chan_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_chan_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
