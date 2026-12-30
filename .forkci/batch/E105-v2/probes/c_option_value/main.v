fn get(n int) ?int {
	return n
}

const maybe = get(5)

fn run() {
	x := maybe != none && maybe > 3
	println(x)
}

fn main() {
	run()
}
