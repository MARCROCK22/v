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
	} else if maybe == none {
		println('again')
	} else if maybe != none {
		println('yes')
	} else {
		println('else')
	}
}

fn main() {
	run()
}
