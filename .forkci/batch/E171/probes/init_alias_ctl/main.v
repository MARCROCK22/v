const size = 2

struct Box[T] {
	value T
}

type Boxes = [2]Box[int]

fn main() {
	a := Boxes{init: Box[int]{index}}
	println(a[1].value)
}
