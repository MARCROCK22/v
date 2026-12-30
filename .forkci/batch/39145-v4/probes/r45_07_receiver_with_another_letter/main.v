struct Point {
	x int
}

struct Box[T] {
	value T
}

fn (b Box[U]) show() {
	$for field in U.fields {
		println(field.name)
	}
	println(b.value)
}

fn main() {
	Box[Point]{}.show()
}
