fn get(n int) ?int {
	return n
}

const maybe = get(5)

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
