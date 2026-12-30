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

fn f[T](value T) {
	mut p := Point{
		list: [1]
	}
	p.list[0] = 3
	println(p.list)
	println(value)
}

fn main() {
	f(1)
}
