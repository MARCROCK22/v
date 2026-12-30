import value

struct Base {
	n int = 6
}

struct Box[T] {
	Base
	q T
}

fn main() {
	println(Box[int]{}.n)
	println(value.Box[int]{}.z)
}
