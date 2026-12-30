struct Inner {
	n int
}

struct Point {
	x     int
	inner Inner
}

struct Box[T] {
	value T
}

fn (b Box[T]) show() {
	$for field in b.value.fields {
		println(field.name)
	}
	$for field in b.value.inner.fields {
		println(field.name)
	}
}

fn show[T](box Box[T], value T) {
	$for field in box.value.inner.fields {
		println(field.name)
	}
	$for field in value.inner.fields {
		println(field.name)
	}
	copy := value
	$for field in copy.inner.fields {
		println(field.name)
	}
}

fn main() {
	Box[Point]{}.show()
	show(Box[Point]{}, Point{})
}
