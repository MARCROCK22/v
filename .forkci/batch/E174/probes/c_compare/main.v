fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		println(x == 5)
		println(x > 7)
	}
}

fn main() {
	run()
}
