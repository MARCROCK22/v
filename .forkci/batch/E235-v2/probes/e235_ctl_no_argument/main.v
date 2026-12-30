fn five() int {
	return 5
}

struct Handler {
	run fn () int = five
}

fn main() {
	h := Handler{}
	println(h.run())
}
