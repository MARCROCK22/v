fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	ch := chan Item{cap: 1}
	ch <- Item{
		text: 'given'
		size: 1
	}
	item := <-ch or { return }
	println(item.text)
}
