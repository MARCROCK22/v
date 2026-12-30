const size = 2

struct Box[T] {
	value T
}

const boxes = [size]Box[int]{init: Box[int]{index}}

fn main() {
	println(boxes[1].value)
}
