type Number = int

fn find(n int) ?Number {
	if n == 0 {
		return none
	}
	return Number(n)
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
