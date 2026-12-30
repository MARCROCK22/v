fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	f := fn () string {
		return 'x'
	}
	if maybe == none {
		println('none')
	} else if f() == 'x' && maybe != none {
		println('yes')
	}
}

fn main() {
	run()
}
