fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	n := if x == none { 0 } else { x + 1 }
	println(n)
}

fn main() {
	run(get(5))
}
