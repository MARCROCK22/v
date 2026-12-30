fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn show(first fn () int) int {
	return Box{}.n * 100 + first()
}

fn main() {
	println(show(fn () int {
		return 99
	}))
}
