fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		f := fn (x int) int {
			return x + 1
		}
		println(f(1))
		println(x)
	}
}

fn main() {
	run()
}
