@[generated]
module main

struct thing {
	n int
}

enum level {
	low
	high
}

struct box[T] {
	v T
}

struct pair[A, B] {
	a A
	b B
}

fn (b box[T]) get() T {
	return b.v
}

fn main() {
	boxes := [[1, 2], [3, 4]]
	thing := 1
	if boxes[thing].len == 2 {
		println(boxes[thing])
	}
	box := [true, true]
	if box[thing] {
		println('value')
	}
}
