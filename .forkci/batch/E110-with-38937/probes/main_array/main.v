fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	first := fn () int {
		return 99
	}
	println([]Box{len: 1}[0].n)
	println(first())
}
