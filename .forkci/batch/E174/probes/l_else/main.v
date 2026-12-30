fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x == none {
		println('none')
	} else {
		println(x * 2)
	}
}

fn main() {
	run(get(5))
}
