struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show(x int) {
	f := fn () Vec {
		return Vec{5}
	}
	println(f().y)
	println(x)
}

fn main() {
	show(7)
}
