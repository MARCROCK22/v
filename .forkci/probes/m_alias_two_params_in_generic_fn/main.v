type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

fn top[A, B](a A, b B) string {
	h := Holder[A]{a}
	g := Holder[B]{b}
	return h.name() + ' ' + g.name()
}

fn main() {
	println(top(Id(1), 2))
	println(top(3, Id(4)))
}
