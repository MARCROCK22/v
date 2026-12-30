struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show(x int) {
	f := fn () []int {
		return [5, 6]
	}
	println(f()[1])
	println(x)
}

fn main() {
	show(7)
}
