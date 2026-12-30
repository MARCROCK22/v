fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x != none && x > 3 && x < 9 {
		println(x + 1)
	}
}

fn main() {
	run(get(5))
}
