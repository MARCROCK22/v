module main

fn (item &Item) x_receiver_use() int {
	mut n := 0
	for _ in 0 .. 3 {
		cb := fn [item] () int {
			return item.name.len
		}
		n += cb()
	}
	return n
}

fn case_x_receiver(round int) {
	item := Item{'n${round}', []}
	check(item.x_receiver_use() == 6, 1)
	check(item.name == 'n${round}', 1)
}
