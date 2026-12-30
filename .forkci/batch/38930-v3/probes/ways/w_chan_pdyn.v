module main

fn w_chan_pdyn_f(v string, round int) string {
	ch := chan string{cap: 2}
	if round >= 0 {
		cb := fn [v, ch] () {
			ch <- v
		}
		cb()
		cb()
	}
	first := <-ch
	check(first == 'r${round}', 1)
	second := <-ch
	return second
}

fn case_w_chan_pdyn(round int) {
	src := 'r${round}'
	got := w_chan_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
