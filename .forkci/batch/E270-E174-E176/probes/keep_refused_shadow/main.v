fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run(maybe int) {
	println(maybe == none)
}

fn main() {
	run(5)
	println(maybe == none)
}
