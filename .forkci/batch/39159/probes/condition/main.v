import value

struct Box[T] {
	q T
}

fn main() {
	if Box[int]{ q: 1 }.q == 1 && value.Box[int]{}.z == 0.5 {
		println('yes')
	}
}
