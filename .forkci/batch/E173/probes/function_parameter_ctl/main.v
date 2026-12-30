struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn make() Box[int] {
	return Box[int]{5}
}

fn show(x int, f fn () Box[int]) {
	println(f().v)
	println(x)
}

fn main() {
	show(7, make)
}
