type Items = []int

struct Box[T] {
mut:
	items T
}

fn (b Box[T]) next() int {
	return b.items.last() + 1
}

fn (mut b Box[T]) take() int {
	return b.items.pop() + 1
}

fn main() {
	mut b := Box[Items]{
		items: Items([1, 2])
	}
	println(b.next())
	println(b.take())
	println(b.items.len)
}
