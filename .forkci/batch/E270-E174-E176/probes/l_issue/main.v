fn find(n int) ?int {
	if n == 0 {
		return none
	}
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
	run(find(5))
}
