module main

struct Box {
	v []int = [1, 2].map(it + 1)
}

fn main() {
	println(Box{}.v)
}
