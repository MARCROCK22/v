fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	if none == maybe {
		println('none')
	} else if none != maybe {
		println('yes')
	}
}

fn main() {
	run()
}
