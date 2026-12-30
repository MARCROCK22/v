fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	n := if x != none { x } else { 0 }
	println(n + 1)
}

fn main() {
	run(get(5))
}
