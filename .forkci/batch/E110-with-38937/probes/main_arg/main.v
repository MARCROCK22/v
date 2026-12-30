fn add_ten(n int) int {
	return n + 10
}

struct Box {
	n int = add_ten(1)
}

fn main() {
	add_ten := fn (n int) int {
		return n * 100
	}
	println(Box{}.n)
	println(add_ten(1))
}
