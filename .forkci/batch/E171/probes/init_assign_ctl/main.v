const size = 2

struct Box[T] {
	value T
}

fn main() {
	mut a := [2]Box[int]{}
	a = [2]Box[int]{init: Box[int]{index}}
	println(a[1].value)
}
