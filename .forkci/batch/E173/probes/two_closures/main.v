struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	f := fn () int {
		return 4
	}
	println(f())
	g := fn () Box[int] {
		return Box[int]{5}
	}
	println(g().v)
	println(x)
}

fn main() {
	show(7)
}
