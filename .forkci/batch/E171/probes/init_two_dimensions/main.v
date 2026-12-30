const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [size][size]Box[int]{init: [size]Box[int]{init: Box[int]{3}}}
	println(a.len)
	println(a[1][1].value)
}
