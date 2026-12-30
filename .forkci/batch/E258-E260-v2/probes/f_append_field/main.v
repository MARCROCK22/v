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
	mut box := Box{}
	for i in 0 .. 4 {
		box.list << half(i) or { 10 }
	}
	return box.list[1] + box.list[2] + box.list.len
}

fn main() {
	println(value())
}
