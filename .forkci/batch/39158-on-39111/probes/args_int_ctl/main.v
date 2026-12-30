import value

struct Box[T] {
	q T
}

struct Item {
	n int = 3
}

fn main() {
	a := Box[int]{ q: 1 }.q
	println(a)
	println(value.Thing{}.t)
}
