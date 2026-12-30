import shapes

struct Point {
mut:
	x int
}

struct Size {
	w int
}

struct Box[T] {
mut:
	value T
	point Point
}

fn (mut b Box[T]) set(value T) {
	b.value = value
	b.point.x = 5
}

fn main() {
	mut p := Point{}
	shapes.change(mut p)
	println(p.x)
	println(shapes.own(Size{}))
	println(shapes.own(p))
	mut b := Box[Point]{}
	b.set(p)
	println(b.value.x + b.point.x)
	other := shapes.Crate[Point]{
		value: p
	}
	println(other.value.x)
}
