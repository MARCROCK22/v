fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

struct Box {
mut:
	n    int
	text string
	list []int
}

fn value() int {
	mut box := Box{
		n: 5
	}
	box.n += half(1) or { 10 }
	box.n -= half(4) or { 10 }
	return box.n
}

fn main() {
	println(value())
}
