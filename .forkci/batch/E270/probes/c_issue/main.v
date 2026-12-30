fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	if maybe == none {
		println('none')
	} else if maybe != none && maybe > 3 {
		println('yes')
	}
}

fn main() {
	run()
}
