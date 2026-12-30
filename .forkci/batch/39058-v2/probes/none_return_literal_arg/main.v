fn next(x int) int {
	return x + 1
}

fn main() {
	show := fn (o ?int) {
		if o == none {
			return
		}
		println(next(o))
	}
	show(3)
}
