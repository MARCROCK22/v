interface Shape {
	area() int
}

struct Square {
	n int
}

fn (s Square) area() int {
	return s.n * s.n
}

fn total[T](first T, list ...Shape) string {
	mut sum := 0
	for s in list {
		sum += s.area()
	}
	return '${T.name} ${sum}'
}

fn main() {
	println(total('a', Square{1}, Square{2}))
	list := [Shape(Square{3})]
	println(total(1, ...list))
}
