fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(maybe ?int) {
	if maybe != none {
		println(maybe == none)
	}
}

fn main() {
	run(find(5))
}
