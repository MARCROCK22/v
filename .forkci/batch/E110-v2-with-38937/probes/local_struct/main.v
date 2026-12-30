fn first() int {
	return 3
}

fn main() {
	struct Box {
		n int = first()
	}
	other := 99
	println(Box{}.n)
	println(other)
}
