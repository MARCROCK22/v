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
	b.size = 3
	b.size++
	b.point.y = 5
	mut o := Outer[int]{}
	o.n = 2
	o.size = 6
	println(b.total())
	println(o.n + o.size)
}

fn main() {
	f(1)
}
