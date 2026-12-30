const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [4]Box[int]{init: Box[int]{index}}
	println(a.len)
	println(a[3].value)
}
