fn main() {
	struct Point {
		x int
	}

	struct Inner[T] {
		value T
	}

	struct Outer[T] {
		inner Inner[T]
	}

	o := Outer[Point]{
		inner: Inner[Point]{
			value: Point{5}
		}
	}
	println(o.inner.value.x)
}
