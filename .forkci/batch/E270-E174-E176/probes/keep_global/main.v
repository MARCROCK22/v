fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

__global maybe ?int

fn main() {
	maybe = find(5)
	if maybe == none {
		println('none')
	} else if maybe != none {
		println('yes')
	}
}
