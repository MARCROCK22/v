const size = 2

struct Box[T] {
	value T
}

struct Row {
	boxes [2]Box[int] = [2]Box[int]{init: Box[int]{6}}
}

fn main() {
	println(Row{}.boxes[1].value)
}
