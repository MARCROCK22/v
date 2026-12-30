fn get(n int) ?int {
	return n
}

const maybe = get(5)

fn run() {
	if maybe != none {
		println(maybe + 1)
	}
}

fn main() {
	run()
}
