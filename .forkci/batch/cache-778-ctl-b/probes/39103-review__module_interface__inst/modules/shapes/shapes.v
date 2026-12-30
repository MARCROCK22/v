@[generated]
module shapes

pub interface Shape {
	area() int
}

struct thing {
	n int
}

struct Box[T] {
	v T
	k int
}

fn (b Box[T]) area() int {
	return b.k * 2
}

pub fn shape(n int) Shape {
	return Box[thing]{
		v: thing{n}
		k: n
	}
}

pub fn shapes_of(n int) []Shape {
	return [Shape(Box[thing]{
		v: thing{n}
		k: n
	}), shape(n + 1)]
}
