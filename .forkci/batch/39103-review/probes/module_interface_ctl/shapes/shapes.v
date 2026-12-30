@[generated]
module shapes

pub interface Shape {
	area() int
}

struct Thing {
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
	return Box[Thing]{
		v: Thing{n}
		k: n
	}
}

pub fn shapes_of(n int) []Shape {
	return [Shape(Box[Thing]{
		v: Thing{n}
		k: n
	}), shape(n + 1)]
}
