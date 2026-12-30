module main

fn w_chan_arrstr_f(round int) []string {
	ch := chan []string{cap: 2}
	if round >= 0 {
		v := ['r${round}', 'b']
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

fn case_w_chan_arrstr(round int) {
	got := w_chan_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
