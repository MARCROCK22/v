fn twice(n int) int {
	return n * 2
}

fn get_fn() ?fn (int) int {
	return twice
}

const x = get_fn()

fn run() {
	if x != none {
		println(x(4))
	}
}

fn main() {
	run()
}
