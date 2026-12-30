fn get(n int) ?int {
	return n
}

const maybe = get(5)

fn run() bool {
	return maybe != none && maybe > 3
}

fn main() {
	println(run())
}
