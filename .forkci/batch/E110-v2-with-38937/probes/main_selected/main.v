import dep { first }

struct Box {
	n int = first()
}

fn main() {
	first := fn () int {
		return 99
	}
	println(Box{}.n)
	println(first())
}
