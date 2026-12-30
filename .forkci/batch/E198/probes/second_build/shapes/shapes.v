module shapes

const size = 2

struct Box[T] {
	value T
}

struct Row {
	boxes [size]Box[int]
}

pub fn total(n int) int {
	a := [size]Box[int]{init: Box[int]{index + n}}
	mut sum := 0
	for b in a {
		sum += b.value
	}
	return sum
}

pub fn last(n int) int {
	r := Row{
		boxes: [size]Box[int]{init: Box[int]{index + n}}
	}
	return r.boxes[1].value
}
