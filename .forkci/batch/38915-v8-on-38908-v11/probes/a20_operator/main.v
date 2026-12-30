type Id = int

struct Holder[T] {
	value T
}

fn (a Holder[T]) + (b Holder[T]) Holder[T] {
	return Holder[T]{
		value: a.value + b.value
	}
}

fn (a Holder[T]) == (b Holder[T]) bool {
	return a.value == b.value
}

fn (a Holder[T]) name() string {
	return T.name
}

type IdHolder = Holder[Id]

fn main() {
	a := IdHolder{ value: 1 }
	b := IdHolder{ value: 2 }
	c := a + b
	println(c.value)
	println(c.name())
	println(a == b)
	println(a != b)
}
