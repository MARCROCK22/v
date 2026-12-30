const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [2]Box[int]{init: Box[int]{index + 5}}
	println(a[0].value)
	println(a[1].value)
}
