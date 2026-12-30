struct Point {
	x int
}

fn main() {
	struct Crate[T] {
		value T
	}

	c := Crate[Point]{
		value: Point{5}
	}
	println(c.value.x)
}
