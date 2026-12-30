fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(maybe ?int) {
	ready := true
	if maybe == none {
		println('none')
	} else if ready && maybe != none {
		println('yes')
	}
}

fn main() {
	run(find(5))
}
