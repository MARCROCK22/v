const size = 3

@[params]
struct Wants {
	n int
	list []int = [1].map(it + size)
}

fn wants(w Wants) int {
	return w.n * 100 + w.list[0]
}

struct Box {
	k int
	v int = wants()
}

fn main() {
	println(Box{}.v)
}
