fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	ch := chan Item{cap: 2}
	ch <- Item{
		text: 'given'
		size: 1
	}
	ch.close()
	for _ in 0 .. 2 {
		if item := <-ch {
			println(item.text)
		} else {
			println('closed')
		}
	}
}
