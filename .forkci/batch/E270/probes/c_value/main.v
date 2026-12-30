fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	x := if maybe == none { 'none' } else if maybe != none { 'yes' } else { 'else' }
	println(x)
}

fn main() {
	run()
}
