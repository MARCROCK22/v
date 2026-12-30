module main

fn w_chan_lit_f(round int) string {
	ch := chan string{cap: 2}
	if round >= 0 {
		v := 'r0'
		cb := fn [v, ch] () {
			ch <- v
		}
		cb()
		cb()
	}
	first := <-ch
	check(first == 'r0', 1)
	second := <-ch
	return second
}

fn case_w_chan_lit(round int) {
	got := w_chan_lit_f(round)
	check(got == 'r0', 2)
}
