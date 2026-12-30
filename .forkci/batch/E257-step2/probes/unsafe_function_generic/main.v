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

@[unsafe]
fn f[T](value T) {
	mut p := Point{}
	p.x = 3
	println(p.x)
	println(value)
}

fn main() {
	unsafe { f(1) }
}
