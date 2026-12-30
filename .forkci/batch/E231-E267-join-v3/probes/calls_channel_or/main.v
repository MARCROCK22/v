@[has_globals]
module main

__global count int

struct Item {
	id   int = next()
	text string
}

fn next() int {
	count++
	return count
}

fn main() {
	ch := chan Item{cap: 1}
	ch <- Item{
		id: 9
		text: 'a'
	}
	item := <-ch or { return }
	println('${item.text} ${count}')
}
