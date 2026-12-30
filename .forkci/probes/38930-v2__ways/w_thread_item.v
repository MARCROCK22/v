module main

fn w_thread_item_f(round int) Item {
	v := Item{name: 'r${round}', tags: ['a']}
	t := spawn fn [v] () Item {
		return v
	}()
	return t.wait()
}

fn case_w_thread_item(round int) {
	got := w_thread_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
