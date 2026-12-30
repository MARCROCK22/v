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

fn find() ?Item {
	return Item{
		id: 9
		text: 'a'
	}
}

fn main() {
	item := find() or { return }
	println('${item.text} ${count}')
}
