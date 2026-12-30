struct Item {
	x int
}

struct Box[T] {
	value T
	n     int
}

fn (b Box[T]) count() int {
	return b.n
}

struct Pair[A, B] {
	first  A
	second B
}

type Dict = map[string]int

const size = 3

type Any = Box[map[string]int] | Item

fn main() {
	b := Box[map[string]int]{
		value: {'a': 1}
		n:     4
	}
	println(b.value)
	println(b.count())
	any := Any(b)
	if any is Box[map[string]int] {
		println(any.value)
	}
	match any {
		Box[map[string]int] { println('box ${any.n}') }
		Item { println('item') }
	}
	c := any as Box[map[string]int]
	println(c.n)
}
