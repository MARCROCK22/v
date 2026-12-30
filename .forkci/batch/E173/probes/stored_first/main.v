struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	f := fn () Box[int] {
		return Box[int]{5}
	}
	b := f()
	println(b.v)
	g := fn () []int {
		return [5, 6]
	}
	c := g()
	println(c[1])
	println(x)
}

fn main() {
	show(7)
}
