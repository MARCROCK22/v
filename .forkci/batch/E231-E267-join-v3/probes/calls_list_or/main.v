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
	items := [Item{
		id: 9
		text: 'a'
	}]
	for i in 0 .. 3 {
		item := items[i] or { continue }
		println(item.text)
	}
	println(count)
}
