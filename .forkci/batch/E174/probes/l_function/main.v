fn twice(n int) int {
	return n * 2
}

fn get_fn() ?fn (int) int {
	return twice
}

fn run(x ?fn (int) int) {
	if x != none {
		println(x(4))
	}
}

fn main() {
	run(get_fn())
}
