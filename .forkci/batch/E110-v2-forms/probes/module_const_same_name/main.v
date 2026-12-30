import m

fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	println(Box{}.n)
	println(m.first)
	println([]Box{len: 1}[0].n)
}
