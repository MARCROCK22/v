struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn make() Box[int] {
	return Box[int]{5}
}

fn show[T](x T, f fn () Box[int]) {
	println(f().v)
	println(x)
}

fn main() {
	show(7, make)
}
