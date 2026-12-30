struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	f := fn () []int {
		return [5, 6]
	}
	println(f().len)
	println(f().map(it + 1))
	println(f().str())
	println(x)
}

fn main() {
	show(7)
}
