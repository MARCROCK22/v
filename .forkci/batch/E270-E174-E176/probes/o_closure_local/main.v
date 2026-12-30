fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		f := fn () int {
			x := 9
			return x + 1
		}
		println(f())
		println(x)
	}
}

fn main() {
	run()
}
