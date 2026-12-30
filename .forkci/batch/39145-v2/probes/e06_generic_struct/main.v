struct Point {
	x int
}

struct Box[T] {
	value T
	count int
}

fn (b Box[T]) show() {
	$for item in T.fields {
		println('type ${item.name}')
	}
	$for item in Box[T].fields {
		println('box ${item.name}')
	}
	$for item in b.fields {
		println('receiver ${item.name}')
	}
}

fn main() {
	Box[Point]{}.show()
}
