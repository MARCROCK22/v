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

fn double(n int) int {
	return n * 2
}

fn f[T](value T) {
	mut point := struct {
		x: double(value)
		y: 1
	}
	point.x = 5
	println(point.x + point.y)
}

fn main() {
	f(1)
}
