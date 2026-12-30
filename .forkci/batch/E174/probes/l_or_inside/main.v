fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	if x != none {
		y := x or { 0 }
		println(y)
	}
}

fn main() {
	run(get(5))
}
