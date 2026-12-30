struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show(x int) {
	f := fn (n int) Box[int] {
		return Box[int]{n}
	}
	println(f(5).v)
	println(x)
}

fn main() {
	show(7)
}
