const grow = add_ten

fn add_ten(n int) int {
	return n + 10
}

struct Box {
	n int = grow(1)
}

fn main() {
	println(Box{}.n)
}
