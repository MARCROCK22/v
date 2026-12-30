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
	items := {
		'x': Item{
			id: 9
			text: 'a'
		}
	}
	item := items['x'] or { return }
	println('${item.text} ${count}')
}
