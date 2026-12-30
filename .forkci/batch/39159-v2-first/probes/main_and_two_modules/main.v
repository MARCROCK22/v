import value
import value2

struct Box[T] {
	q T
}

fn main() {
	println(value.Box[int]{}.z)
	println(value2.Box[int]{}.z)
	println(Box[int]{ q: 1 }.q)
}
