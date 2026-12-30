struct Item {
	n int
}

fn main() {
	queue := &chan Item{cap: 1}
	ch := *queue
	ch <- Item{7}
	item := <-ch
	println(item.n)
}
