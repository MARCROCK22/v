fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn run() {
	first := fn () int {
		return 99
	}
	defer {
		println(first())
	}
	println(Box{}.n)
}

fn main() {
	run()
}
