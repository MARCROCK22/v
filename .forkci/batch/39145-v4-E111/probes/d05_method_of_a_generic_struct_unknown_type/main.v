struct Point {
	x int
}

const point = Point{}

struct Box[T] {
	x T
}

fn (b Box[T]) show() {
	$for item in Settings.fields {
		println(item.name)
	}
	println(b.x)
}

fn main() {
	Box[int]{}.show()
}
