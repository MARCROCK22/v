fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(maybe ?int) {
	if none == maybe {
		println('none')
	} else if none != maybe {
		println('yes')
	}
}

fn main() {
	run(find(5))
}
