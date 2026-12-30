const size = 2

struct Box[T] {
	value T
}

struct Row {
	boxes [size]Box[int] = [size]Box[int]{init: Box[int]{6}}
}

fn main() {
	println(Row{}.boxes[1].value)
}
