fn get(n int) ?int {
	return n
}

const maybe = get(5)

fn run() {
	if maybe != none && maybe > 7 {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run()
}
