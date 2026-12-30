module main

fn w_chan_plit_f(v string, round int) string {
	ch := chan string{cap: 2}
	if round >= 0 {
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

fn case_w_chan_plit(round int) {
	src := 'r0'
	got := w_chan_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
