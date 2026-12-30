module main

fn w_chan_pown_f(v string, round int) string {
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

fn case_w_chan_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_chan_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
