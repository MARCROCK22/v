module main

fn w_chan_arrarr_f(round int) [][]string {
	ch := chan [][]string{cap: 2}
	if round >= 0 {
		v := [['r${round}']]
		cb := fn [v, ch] () {
			ch <- v
		}
		cb()
		cb()
	}
	first := <-ch
	check(first == [['r${round}']], 1)
	second := <-ch
	return second
}

fn case_w_chan_arrarr(round int) {
	got := w_chan_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
