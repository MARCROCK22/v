struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn (b Box[T]) show() {
	f := fn () Box[int] {
		return Box[int]{5}
	}
	println(f().v)
	println(b.v)
}

fn main() {
	Box[string]{'a'}.show()
}
