import value

struct Box[T] {
	q [3]T
}

fn main() {
	println(Box[int]{ q: [1, 2, 3]! }.q[2])
	println(value.Box[int]{}.z)
}
