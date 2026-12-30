fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run() {
	if maybe == none {
		return
	}
	println(maybe != none)
}

fn main() {
	run()
}
