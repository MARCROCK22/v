struct Item {
mut:
	n int
}

const items = [Item{}]

fn grow(mut i Item) {
	i.n++
}

fn main() {
	grow(mut items[0])
	println(items[0].n)
}
