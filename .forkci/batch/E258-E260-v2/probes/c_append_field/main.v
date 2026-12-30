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
	mut box := Box{}
	for i in 0 .. 4 {
		box.list << half(i) or { 10 }
	}
	box.list[1] + box.list[2] + box.list.len
} else {
	0
}

fn main() {
	println(x)
}
