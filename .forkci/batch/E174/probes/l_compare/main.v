fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x != none {
		println(x == 5)
		println(x > 7)
	}
}

fn main() {
	run(get(5))
}
