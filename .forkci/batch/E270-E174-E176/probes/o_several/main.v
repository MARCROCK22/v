fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		x, y := 1, 2
		println(x + y)
	}
}

fn main() {
	run()
}
