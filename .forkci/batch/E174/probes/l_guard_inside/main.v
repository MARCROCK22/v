fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x != none {
		if y := x {
			println(y)
		}
	}
}

fn main() {
	run(get(5))
}
