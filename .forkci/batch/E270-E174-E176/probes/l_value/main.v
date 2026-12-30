fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(maybe ?int) {
	x := if maybe == none { 'none' } else if maybe != none { 'yes' } else { 'else' }
	println(x)
}

fn main() {
	run(find(5))
}
