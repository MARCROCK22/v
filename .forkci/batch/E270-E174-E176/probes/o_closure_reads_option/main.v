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
			return x or { 0 }
		}
		println(f())
	}
}

fn main() {
	run()
}
