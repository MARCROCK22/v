fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn show(n int) {
	println(n)
}

fn run(x ?int) {
	if x != none {
		show(x)
	}
}

fn main() {
	run(get(5))
}
