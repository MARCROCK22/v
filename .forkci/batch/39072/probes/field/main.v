type Items = []int
struct Box {
mut:
	items Items
}

fn (b &Box) next() int {
	return b.items.last() + 1
}

fn main() {
	mut b := Box{[1, 2]}
	println(b.items.last() + 1)
	println(b.next())
	println(b.items.pop() + 1)
}
