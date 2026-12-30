fn get(n int) ?int {
	return n
}

fn run(maybe ?int) {
	if maybe == none {
		println('none')
	} else if maybe != none && maybe > 3 {
		println('yes')
	}
}

fn main() {
	run(get(5))
}
