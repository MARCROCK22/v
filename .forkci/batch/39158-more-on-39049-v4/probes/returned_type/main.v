import value

struct Box[T] {
	q T
}

fn g() value.Box[int] {
	return value.Box[int]{
		v: Box[int]{ q: 1 }.q
	}
}

fn main() {
	println(g().v)
}
