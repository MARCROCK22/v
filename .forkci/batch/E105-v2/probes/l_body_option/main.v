fn get(n int) ?int {
	return n
}

fn run(maybe ?int) {
	if maybe != none {
		println(maybe + 1)
	}
}

fn main() {
	run(get(5))
}
