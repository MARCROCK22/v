fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x == none {
		return
	}
	println(x + 1)
}

fn main() {
	run(get(5))
}
