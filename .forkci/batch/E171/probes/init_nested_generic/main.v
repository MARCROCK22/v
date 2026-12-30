const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [size]Box[Box[int]]{init: Box[Box[int]]{Box[int]{index}}}
	println(a[1].value.value)
}
