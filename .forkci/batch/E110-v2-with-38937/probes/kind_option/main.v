fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	mut first := ?int(5)
	println(first or { 0 })
	first = none
	println(first or { 0 })
	first = ?int(Box{}.n)
	if value := first {
		println(value + 5)
	}
}
