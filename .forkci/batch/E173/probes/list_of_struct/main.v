struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	f := fn () []Box[int] {
		return [Box[int]{5}]
	}
	println(f()[0].v)
	println(x)
}

fn main() {
	show(7)
}
