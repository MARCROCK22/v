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
	mut p := Point{}
	$for field in Point.fields {
		$if field.typ is int {
			p.$(field.name) = 4
		}
	}
	println(p.x + p.y)
	println(value)
}

fn main() {
	f(1)
}
