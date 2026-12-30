fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(maybe ?int) {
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
	run(find(5))
}
