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

fn f(value int) {
	mut b := Box[int]{
		value: value
	}
	unsafe {
		b.value = value + 1
	}
	println(b.value)
}

fn main() {
	f(1)
}
