struct Vec[T] {
	x T
}

fn (a Vec[T]) + (b Vec[T]) Vec[T] {
	return Vec[T]{a.x + b.x}
}

struct V {
	points []Vec[int]
}

fn (a V) == (b V) bool {
	mut left := a.points.clone()
	left[0] += Vec[int]{1}
	return left[0].x == b.points[0].x + 1
}

fn main() {
	println(V{[Vec[int]{1}]} in [V{[Vec[int]{1}]}])
	println(V{[Vec[int]{1}]} in [V{[Vec[int]{2}]}])
}
