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

fn yes() bool {
	return true
}

const x = if yes() {
	mut box := Box{
		n: 5
	}
	box.n += half(1) or { 10 }
	box.n -= half(4) or { 10 }
	box.n
} else {
	0
}

fn main() {
	println(x)
}
