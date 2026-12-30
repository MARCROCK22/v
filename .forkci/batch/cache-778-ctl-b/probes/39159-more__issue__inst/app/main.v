import value

struct Box[T] {
	q T
}

fn main() {
	println('${value.Box[int]{}.k} ${Box[int]{ q: 1 }.q}')
}
