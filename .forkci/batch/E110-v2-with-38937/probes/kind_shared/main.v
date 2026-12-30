fn first() int {
	return 3
}

struct Box {
	n int = first()
}

struct Counter {
mut:
	n int
}

fn main() {
	shared first := Counter{8}
	lock first {
		first.n++
	}
	rlock first {
		println(first.n)
	}
	println(Box{}.n)
}
