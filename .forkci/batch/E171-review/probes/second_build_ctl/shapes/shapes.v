module shapes

const size = 2

struct Box[T] {
	value T
}

struct Row {
	boxes [2]Box[int]
}

pub fn total(n int) int {
	a := [2]Box[int]{init: Box[int]{index + n}}
	mut sum := 0
	for b in a {
		sum += b.value
	}
	return sum
}

pub fn last(n int) int {
	r := Row{
		boxes: [2]Box[int]{init: Box[int]{index + n}}
	}
	return r.boxes[1].value
}
