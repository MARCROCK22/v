struct Plain {
	n int
}

fn show(p Plain) int {
	return p.n
}

struct Handler {
	run fn (Plain) int = show
}

fn main() {
	h := Handler{}
	println(h.run(Plain{2}))
}
