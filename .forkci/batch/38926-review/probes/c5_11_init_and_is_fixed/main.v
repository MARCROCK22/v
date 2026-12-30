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

type Any = Box[[3]int] | Item

fn main() {
	b := Box[[3]int]{
		value: [1, 2, 3]!
		n:     4
	}
	println(b.value)
	println(b.count())
	any := Any(b)
	if any is Box[[3]int] {
		println(any.value)
	}
	match any {
		Box[[3]int] { println('box ${any.n}') }
		Item { println('item') }
	}
	c := any as Box[[3]int]
	println(c.n)
}
