import sizes

struct Box {
	n int = sizes.size
}

fn main() {
	println(Box{}.n)
	println(sizes.name)
}
