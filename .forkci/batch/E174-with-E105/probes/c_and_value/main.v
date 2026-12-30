fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	println(x != none && x + 1 == 6)
}

fn main() {
	run()
}
