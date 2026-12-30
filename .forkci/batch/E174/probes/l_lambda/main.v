fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x != none {
		println([1, 2].map(it + x))
	}
}

fn main() {
	run(get(5))
}
