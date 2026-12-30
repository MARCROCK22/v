const size = 2

struct Box[T] {
	value T
}

struct Row {
	name  string
	boxes [2]Box[int]
}

fn main() {
	r := Row{
		name:  'r'
		boxes: [2]Box[int]{init: Box[int]{index}}
	}
	println(r.boxes[1].value)
	println(Row{}.boxes[1].value)
}
