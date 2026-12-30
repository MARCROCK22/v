const size = 2

struct Box[T] {
	value T
}

struct Row {
	name  string
	boxes [size]Box[int]
}

fn main() {
	r := Row{
		name:  'r'
		boxes: [size]Box[int]{init: Box[int]{index}}
	}
	println(r.boxes[1].value)
	println(Row{}.boxes[1].value)
}
