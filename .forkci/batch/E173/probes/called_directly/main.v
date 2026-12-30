struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	println(fn () Box[int] {
		return Box[int]{5}
	}().v)
	println(x)
}

fn main() {
	show(7)
}
