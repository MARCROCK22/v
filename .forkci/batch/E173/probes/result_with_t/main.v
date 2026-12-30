struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	f := fn [x] () Box[T] {
		return Box[T]{x}
	}
	println(f().v)
	g := fn [x] () []T {
		return [x]
	}
	println(g()[0])
	println(x)
}

fn main() {
	show(7)
}
