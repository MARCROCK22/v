module main

const double = twice

fn twice(n int) int {
	return n * 2
}

struct Box {
	v int = double(2)
}

fn main() {
	println(Box{}.v)
}
