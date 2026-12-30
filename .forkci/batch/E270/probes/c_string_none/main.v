fn find(n int) ?string {
	if n == 0 {
		return none
	}
	return 'text'
}

const maybe = find(5)

fn run() {
	if maybe == none {
		println('none')
	} else if maybe != none {
		println('yes')
	}
}

fn main() {
	run()
}
