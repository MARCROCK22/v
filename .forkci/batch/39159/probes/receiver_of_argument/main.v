import value

struct Box[T] {
	q T
}

fn (b Box[T]) conv() value.Box[T] {
	return value.Box[T]{
		v: b.q
	}
}

fn main() {
	println(value.take(Box[int]{ q: 1 }.conv()))
}
