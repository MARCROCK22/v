fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	ready := true
	if maybe == none {
		println('none')
	} else if ready && maybe != none {
		println('yes')
	}
}

fn main() {
	run()
}
