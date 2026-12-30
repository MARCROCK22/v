struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show(x int) {
	n := 5
	f := fn [n] () Box[int] {
		return Box[int]{n}
	}
	println(f().v)
	println(x)
}

fn main() {
	show(7)
}
