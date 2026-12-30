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
	mut o := Outer[int]{}
	o.value = value
	println(o.value)
}

fn main() {
	f(1)
}
