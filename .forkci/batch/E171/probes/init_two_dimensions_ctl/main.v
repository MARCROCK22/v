const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [2][2]Box[int]{init: [2]Box[int]{init: Box[int]{3}}}
	println(a.len)
	println(a[1][1].value)
}
