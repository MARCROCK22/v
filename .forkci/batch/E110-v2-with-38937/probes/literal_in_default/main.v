fn first() int {
	return 3
}

struct Box {
	n fn () int = fn () int {
		return first()
	}
}

fn main() {
	first := fn () int {
		return 99
	}
	println(Box{}.n())
	println(first())
}
