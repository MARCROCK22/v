fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	f := fn () {
		println('f')
	}
	if x != none {
		f()
		println(x + 1)
	}
}

fn main() {
	run(get(5))
}
