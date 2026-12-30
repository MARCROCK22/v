const size = 2

struct Box[T] {
	value T
}

fn main() {
	mut a := [size]Box[int]{}
	a = [size]Box[int]{init: Box[int]{index}}
	println(a[1].value)
}
