module main

fn w_chan_item_f(round int) Item {
	ch := chan Item{cap: 2}
	if round >= 0 {
		v := Item{name: 'r${round}', tags: ['a']}
		cb := fn [v, ch] () {
			ch <- v
		}
		cb()
		cb()
	}
	first := <-ch
	check(first.name == 'r${round}' && first.tags == ['a'], 1)
	second := <-ch
	return second
}

fn case_w_chan_item(round int) {
	got := w_chan_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
