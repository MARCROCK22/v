struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show(x int) {
	println(fn () Box[int] {
		return Box[int]{5}
	}().v)
	println(x)
}

fn main() {
	show(7)
}
