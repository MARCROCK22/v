fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	if maybe == none {
		return
	}
	if maybe != none {
		println('yes')
	}
}

fn main() {
	run()
}
