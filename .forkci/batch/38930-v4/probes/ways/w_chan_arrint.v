module main

fn w_chan_arrint_f(round int) []int {
	ch := chan []int{cap: 2}
	if round >= 0 {
		v := [round, 2]
		cb := fn [v, ch] () {
			ch <- v
		}
		cb()
		cb()
	}
	first := <-ch
	check(first == [round, 2], 1)
	second := <-ch
	return second
}

fn case_w_chan_arrint(round int) {
	got := w_chan_arrint_f(round)
	check(got == [round, 2], 2)
}
