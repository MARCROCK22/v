import value

struct Box[T] {
	q T
}

fn main() {
	println(Box[int]{ q: 1 })
	println(value.Box[int]{}.z)
}
