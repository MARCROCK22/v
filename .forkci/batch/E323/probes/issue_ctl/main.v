struct Point {
	x int
}

struct Crate[T] {
	value T
}

fn main() {
	c := Crate[Point]{
		value: Point{5}
	}
	println(c.value.x)
}
