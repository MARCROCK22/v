fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	for i in 0 .. 2 {
		if maybe == none {
			println('none')
		} else if i == 1 && maybe != none {
			println('yes')
		}
	}
}

fn main() {
	run()
}
