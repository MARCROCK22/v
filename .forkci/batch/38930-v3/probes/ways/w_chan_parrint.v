module main

fn w_chan_parrint_f(v []int, round int) []int {
	ch := chan []int{cap: 2}
	if round >= 0 {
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

fn case_w_chan_parrint(round int) {
	src := [round, 2]
	got := w_chan_parrint_f(src, round)
	check(got == [round, 2], 2)
}
