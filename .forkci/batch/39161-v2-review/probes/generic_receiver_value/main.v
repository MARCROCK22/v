import lib

struct Item {
	n int
}

fn (i Item) twice() Item {
	return Item{i.n * 2}
}

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn main() {
	println(lib.f(Box[Item]{ v: Item{3} }))
}
