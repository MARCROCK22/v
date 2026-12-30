struct Point {
	x    int
	list []int
mut:
	y int
}

struct Box[T] {
	value T
mut:
	size  int
	point Point
}

struct Outer[T] {
	Box[T]
mut:
	n int
}

fn (b Box[T]) total() int {
	return b.size + b.point.y
}

fn (mut b Box[T]) set(value T) {
	b.value = value
	b.size = 1
}

fn main() {
	mut b := Box[int]{}
	b.set(2)
	println(b.value)
}
