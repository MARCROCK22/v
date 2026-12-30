fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	mut first := 99
	println(first)
	println(Box{}.n)
	first++
	println(first)
}
