fn find(n int) ?string {
	if n == 0 {
		return none
	}
	return 'text'
}

fn run(maybe ?string) {
	if maybe == none {
		println('none')
	} else if maybe != none {
		println('yes')
	}
}

fn main() {
	run(find(5))
}
