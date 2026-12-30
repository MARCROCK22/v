const size = 2

struct Box[T] {
	value T
}

struct Empty {}

type Maybe[T] = Empty | T

fn main() {
	a := [size]Maybe[int]{init: Maybe[int](index)}
	for x in a {
		match x {
			Empty { println('empty') }
			int { println(x) }
		}
	}
}
